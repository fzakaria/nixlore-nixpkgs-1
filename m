From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix linking against libc++ with lld
Date: Wed, 29 May 2024 01:47:22 +0000
Message-ID: <315251.rc1618066732@nixpkgs.nixlore.dev>
In-Reply-To: <315251.rc1618063510@nixpkgs.nixlore.dev>
References: <315251@nixpkgs.nixlore.dev> <315251.rc1618063510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315251#discussion_r1618066732
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
> @@ -49,9 +49,12 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  # Tries to link test binaries binaries dynamically and fails
> +  # static: Tries to link test binaries binaries dynamically and fails
> +  # llvm: Tries linking with an undefined symbol and fails.
>    doCheck = !stdenv.hostPlatform.isStatic;
>  
> +  checkFlags = lib.optional (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17") "LDFLAGS=-lc++";
> +

on x64 darwin it seems to link to libc++ fine.
```console
$ nix-build -A jemalloc
[...]
$ otool -L result/lib/libjemalloc.dylib
result/lib/libjemalloc.dylib:
        /nix/store/h4fzlgr53fngqx2dk7j5xwzvc5jc3hdm-jemalloc-5.3.0/lib/libjemalloc.2.dylib (compatibility version 0.0.0, current version 0.0.0)
        /nix/store/2yjr5xx0qn1cd72lc3l1mw8k90fg5lxs-libcxx-16.0.6/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)
```
