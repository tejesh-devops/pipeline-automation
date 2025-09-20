# Start from lightweight Alpine Linux
FROM alpine:latest

# Install nginx
RUN apk add --no-cache nginx

# Create nginx run directory
RUN mkdir -p /run/nginx

# Remove default nginx content
RUN rm -rf /usr/share/nginx/html/*

# Copy your website files from host into container
COPY index.html /usr/share/nginx/html/

# Expose port 80
EXPOSE 80

# Run nginx in foreground (so container doesn’t exit)
CMD ["nginx", "-g", "daemon off;"]

