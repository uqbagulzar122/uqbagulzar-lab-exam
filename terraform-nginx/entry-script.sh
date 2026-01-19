#!/bin/bash
yum update -y
yum install nginx -y

openssl req -x509 -nodes -days 365 \
-newkey rsa:2048 \
-keyout /etc/pki/tls/private/nginx.key \
-out /etc/pki/tls/certs/nginx.crt \
-subj "/CN=localhost"

cat <<EOF > /etc/nginx/conf.d/default.conf
server {
  listen 80;
  return 301 https://\$host\$request_uri;
}

server {
  listen 443 ssl;
  ssl_certificate /etc/pki/tls/certs/nginx.crt;
  ssl_certificate_key /etc/pki/tls/private/nginx.key;

  location / {
    root /usr/share/nginx/html;
    index index.html;
  }
}
EOF

echo "<h1>This is Uqba's Terraform environment</h1>" > /usr/share/nginx/html/index.html

systemctl enable nginx
systemctl restart nginx

