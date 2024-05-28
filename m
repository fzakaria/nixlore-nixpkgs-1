From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix linking against libc++ with lld
Date: Tue, 28 May 2024 08:52:48 +0000
Message-ID: <315251.rc1616850449@nixpkgs.nixlore.dev>
In-Reply-To: <315251.rc1616821553@nixpkgs.nixlore.dev>
References: <315251@nixpkgs.nixlore.dev> <315251.rc1616821553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315251#discussion_r1616850449
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
> @@ -47,10 +47,15 @@ stdenv.mkDerivation rec {
> [...]
> +    NIX_LDFLAGS = lib.optionalString (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17") "--allow-shlib-undefined";
> +  };
>  
> -  # Tries to link test binaries binaries dynamically and fails
> -  doCheck = !stdenv.hostPlatform.isStatic;
> +  # static: Tries to link test binaries binaries dynamically and fails
> +  # llvm: Tries linking with an undefined symbol and fails.
> +  doCheck = !stdenv.hostPlatform.isStatic && !(stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17");

tho maybe
```nix
buildFlags = lib.optionals condition [ "LDFLAGS=-lc++" ];
```
is better as that will link jemalloc.so to libc++, which is similar to when compiled with gcc which links to `libstdc++`

or i guess if jmalloc.so is linking with -lc++ can add `LDFLAGS...` to `configureFlags` which will prevent any rebuilds.
