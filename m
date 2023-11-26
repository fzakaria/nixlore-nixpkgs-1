From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: manually define __STDC_ISO_10646__ to fix the build issue against musl
Date: Sun, 26 Nov 2023 16:16:47 +0000
Message-ID: <270143.c1826825546@nixpkgs.nixlore.dev>
In-Reply-To: <270143@nixpkgs.nixlore.dev>
References: <270143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270143#issuecomment-1826825546
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gcc` does pull `stdc-predef.h` on `musl` targets as well:
```
$ nix develop -f. pkgsMusl.libedit
$ dev>echo "" | gcc -E -x c - -o -
# 0 "<stdin>"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "/nix/store/0g45f6dknwhrcdlghs83di91rq5yacq0-musl-1.2.3-dev/include/stdc-predef.h" 1 3 4
# 0 "<command-line>" 2
```
I think `clang` should do the same.
