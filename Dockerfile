FROM alpine:3.25@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc

RUN apk add --no-cache imapsync ca-certificates && \
    adduser -D imapsync

# imapsync detects "Docker context" (disables file logging by default, see
# README) by checking for /Dockerfile — the same trick its own upstream
# image uses: https://imapsync.lamiral.info/INSTALL.d/Dockerfile
COPY Dockerfile /Dockerfile

RUN mkdir -p /cache /logs && chown imapsync:imapsync /cache /logs
VOLUME /cache /logs
USER imapsync

ENTRYPOINT ["imapsync", "--gmail1", "--gmail2"]
