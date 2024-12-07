From: "stevelr" <stevelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: fix startup failure
Date: Sat, 07 Dec 2024 22:41:03 +0000
Message-ID: <362218.c2525331983@nixpkgs.nixlore.dev>
In-Reply-To: <362218@nixpkgs.nixlore.dev>
References: <362218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362218#issuecomment-2525331983
X-GitHub-Login: stevelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... have never experienced this problem. What cert are you using?

@adamcstephens 
It fails for me 100% of the time. I was about to give up on kanidm, thinking it was not mature enough, but figured it would take less time to dig in and diagnose this failure than it would to struggle with ldap. I appreciate your followup on this PR and I'm happy to help continue diagnosing this as kanidm looks like it has a lot of promise.

The cert is an x509-format cert created by certbot with LetsEncrypt
Here's the start of the output from  `openssl s_client -connect foo.example.com:443`
(replaced host with foo.example.com)

```
Connecting to 10.135.1.41
CONNECTED(00000003)
depth=2 C=US, O=Internet Security Research Group, CN=ISRG Root X1
verify return:1
depth=1 C=US, O=Let's Encrypt, CN=E6
verify return:1
depth=0 CN=foo.example.com
verify return:1
---
Certificate chain
 0 s:CN=foo.example.com
   i:C=US, O=Let's Encrypt, CN=E6
   a:PKEY: id-ecPublicKey, 256 (bit); sigalg: ecdsa-with-SHA384
   v:NotBefore: Dec  3 23:36:06 2024 GMT; NotAfter: Mar  3 23:36:05 2025 GMT
 1 s:C=US, O=Let's Encrypt, CN=E6
   i:C=US, O=Internet Security Research Group, CN=ISRG Root X1
   a:PKEY: id-ecPublicKey, 384 (bit); sigalg: RSA-SHA256
   v:NotBefore: Mar 13 00:00:00 2024 GMT; NotAfter: Mar 12 23:59:59 2027 GMT
---
```
I have not added any certs to the host's trust store in /etc/ssl/certs, and haven't used `security.pki.certificateFiles` in the nixos configuration. The ISRG Root X1 signature is accepted, as confirmed by the openssl command.

Adding -vv to the curl command in the postStart script, a successful run (with --cacert) shows:

```
[0-0] * TLSv1.3 (IN), TLS handshake, Server hello (2):
[0-0] * TLSv1.3 (IN), TLS handshake, Encrypted Extensions (8):
[0-0] * TLSv1.3 (IN), TLS handshake, Certificate (11):
[0-0] * TLSv1.3 (IN), TLS handshake, CERT verify (15):
[0-0] * TLSv1.3 (IN), TLS handshake, Finished (20):
[0-0] * TLSv1.3 (OUT), TLS change cipher, Change cipher spec (1):
[0-0] * TLSv1.3 (OUT), TLS handshake, Finished (20):
[0-0] * SSL connection using TLSv1.3 / TLS_AES_256_GCM_SHA384 / x25519 / id-ecPublicKey
```

and the failure case (without this PR) shows:

```
[0-0] * TLSv1.3 (IN), TLS handshake, Server hello (2):
[0-0] * TLSv1.3 (IN), TLS handshake, Encrypted Extensions (8):
[0-0] * TLSv1.3 (IN), TLS handshake, Certificate (11):
[0-0] * TLSv1.3 (OUT), TLS alert, unknown CA (560):
[0-0] * TLS connect error: error:80000002:system library::No such file or directory
[0-0] * [HTTPS-CONNECT] connect, all failed
[0-0] * [HTTPS-CONNECT] connect -> 35, done=0
[0-0] * closing connection #0
```

In case it's relevant, here's the curl version. Some of the search results on the error message suggested that this error may be dependent on the version of the OpenSSL library.

```
$ curl --version
curl 8.11.0 (x86_64-pc-linux-gnu) libcurl/8.11.0 OpenSSL/3.3.2 zlib/1.3.1 brotli/1.1.0 zstd/1.5.6 libidn2/2.3.7 libpsl/0.21.5 libssh2/1.11.1 nghttp2/1.64.0
Release-Date: 2024-11-06
Protocols: dict file ftp ftps gopher gophers http https imap imaps ipfs ipns mqtt pop3 pop3s rtsp scp sftp smb smbs smtp smtps telnet tftp
Features: alt-svc AsynchDNS brotli GSS-API HSTS HTTP2 HTTPS-proxy IDN IPv6 Kerberos Largefile libz NTLM PSL SPNEGO SSL threadsafe TLS-SRP UnixSockets zstd
```


> We can probably just drop all the count logic. systemd has a service timeout of its own.

I agree we don't need a counter. If the kanidm server can take a while to start, we need some kind of availability check, though, because the post-start script imports the user/group provision data into the live server.
