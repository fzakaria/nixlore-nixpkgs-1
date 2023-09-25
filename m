From: "vasu1124" <vasu1124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: curl: add SecureTransport for darwin
Date: Mon, 25 Sep 2023 11:26:22 +0000
Message-ID: <299949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299949
X-GitHub-Login: vasu1124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Is your feature request related to a problem? Please describe.**
On MacOS/darwin, the (private) certificates are typically managed in the system via Keychain (in a corporate environment the certificates are injected there by the enterprise admins).

curl on nix/darwin does not lookup certificates in Keychain by default, such that all MacOS/darwin users with nix need to devise a manual stopgap; in the end exporting all needed certificates into `$NIX_SSL_CERT_FILE` which a) is a temporary solution, and b) reduces the security posture.

Otherwise (without the stopgap), users of nix on MacOS/darwin observe the strangest error messages such as
```
OpenSSL/3.0.10: error:16000069:STORE routines::unregistered scheme
```
coming from all types of tools (like `git`) that somewhere rely on/ use `curl` in their tool-chain.

**Describe the solution you'd like**
in [pksg/tools/networking/curl](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/curl/default.nix), add the default configuration flag `--with-secure-transport`  for compiling curl if `isDarwin`.

Notice the missing `SecureTransport` feature in comparison to `curl` provided by Apple:
```bash
~/.nix-profile/bin/curl -V
curl 8.1.1 (aarch64-apple-darwin22.4.0) libcurl/8.1.1 OpenSSL/3.0.10 zlib/1.2.13 brotli/1.0.9 zstd/1.5.5 libidn2/2.3.4 libssh2/1.11.0 nghttp2/1.51.0
Release-Date: 2023-05-23
Protocols: dict file ftp ftps gopher gophers http https imap imaps mqtt pop3 pop3s rtsp scp sftp smb smbs smtp smtps telnet tftp
Features: alt-svc AsynchDNS brotli GSS-API HSTS HTTP2 HTTPS-proxy IDN IPv6 Kerberos Largefile libz NTLM NTLM_WB SPNEGO SSL threadsafe TLS-SRP UnixSockets zstd
``` 

```bash
/usr/bin/curl -V
curl 8.1.2 (x86_64-apple-darwin22.0) libcurl/8.1.2 SecureTransport (LibreSSL/3.3.6) zlib/1.2.11 nghttp2/1.51.0
Release-Date: 2023-05-30
Protocols: dict file ftp ftps gopher gophers http https imap imaps ldap ldaps mqtt pop3 pop3s rtsp smb smbs smtp smtps telnet tftp
Features: alt-svc AsynchDNS GSS-API HSTS HTTP2 HTTPS-proxy IPv6 Kerberos Largefile libz MultiSSL NTLM NTLM_WB SPNEGO SSL threadsafe UnixSockets
``` 

**Describe alternatives you've considered**
Abandon `curl` from nix and fallback to `curl` from Apple.

**Priorities**
The end-user is forced to investigate/debug to find out that `curl` is the issue, as most of the tools typically do not offer further information.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299949
