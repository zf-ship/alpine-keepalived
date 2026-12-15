
FROM alpine:3.21

LABEL maintainer="admin"
LABEL description="Alpine Linux with Keepalived ARM64"

RUN apk add --no-cache \
    keepalived \
    iproute2 \
    iputils \
    curl \
    bash \
    tzdata \
    && mkdir -p /etc/keepalived

COPY keepalived.conf /etc/keepalived/keepalived.conf

EXPOSE 112

CMD ["keepalived", "--dont-fork", "--log-console", "-f", "/etc/keepalived/keepalived.conf"]
