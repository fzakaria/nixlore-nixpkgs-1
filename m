From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: fix rustls ca-certificates detection
Date: Mon, 05 Aug 2024 20:15:26 +0000
Message-ID: <331754.r2219789818@nixpkgs.nixlore.dev>
In-Reply-To: <331754@nixpkgs.nixlore.dev>
References: <331754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331754#pullrequestreview-2219789818
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM on `x86_64-linux`:

```
$ /nix/store/v97d83ss5hgkm0p4lhghrdbi8v09mh3s-curl-8.8.0-bin/bin/curl --version
curl 8.8.0 (x86_64-pc-linux-gnu) libcurl/8.8.0 rustls-ffi/0.13.0/rustls/0.23.4 zlib/1.3.1 brotli/1.1.0 zstd/1.5.6 libidn2/2.3.7 libpsl/0.21.5 libssh2/1.11.0 nghttp2/1.62.1
Release-Date: 2024-05-22
Protocols: dict file ftp ftps gopher gophers http https imap imaps ipfs ipns mqtt pop3 pop3s rtsp scp sftp smtp smtps telnet tftp
Features: alt-svc AsynchDNS brotli GSS-API HSTS HTTP2 HTTPS-proxy IDN IPv6 Kerberos Largefile libz PSL SPNEGO SSL threadsafe UnixSockets zstd
```

```
$ /nix/store/v97d83ss5hgkm0p4lhghrdbi8v09mh3s-curl-8.8.0-bin/bin/curl --silent --output /dev/null --write-out "%{http_code}\n" https://example.com
200
```

Thanks!

Reviewed-by: cpu <cpu@users.noreply.github.com>
