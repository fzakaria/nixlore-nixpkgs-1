From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: enable HTTP/3 via QUIC
Date: Mon, 24 Mar 2025 13:32:30 +0000
Message-ID: <388953.c2748150204@nixpkgs.nixlore.dev>
In-Reply-To: <388953@nixpkgs.nixlore.dev>
References: <388953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388953#issuecomment-2748150204
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay.

---

I [recently enabled](https://codeberg.org/toastal/nixcfg/src/commit/4e4353d06be3b891e3d283cfac69ea8f7ca139c8/host/olisbokollix/http/h2o.nix#L48) this branch’s module on a production server, with the default route being testable.

```console
$ curl -I --http3 https://toastal.in.th
HTTP/3 200 
server: h2o/2.3.0-DEV
content-length: 254
date: Mon, 24 Mar 2025 13:28:08 GMT
content-type: text/html
last-modified: Mon, 24 Mar 2025 13:24:14 GMT
etag: "67e15cfe-fe"
vary: accept-encoding
accept-ranges: bytes
referrer-policy: strict-origin-when-cross-origin
x-frame-options: DENY
x-content-type-options: nosniff
x-xss-protection: 1;mode=block
content-security-policy: default-src 'self'; img-src 'self' https:; object-src 'none'; base-uri 'self'
```

We can see HTTP/3 support.
