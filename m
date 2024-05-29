From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix linking against libc++ with lld
Date: Wed, 29 May 2024 01:52:16 +0000
Message-ID: <315251.rc1618069650@nixpkgs.nixlore.dev>
In-Reply-To: <315251.rc1618063510@nixpkgs.nixlore.dev>
References: <315251@nixpkgs.nixlore.dev> <315251.rc1618063510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315251#discussion_r1618069650
X-GitHub-Login: RossComputerGuy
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

> so this is not restricted to LLVM17+ as it is an issue for all LLVMs nor does it seem to be related to lld.

Interesting, with `pkgsLLVM` there are a good number of cases where LLVM 17 introduces certain defaults that cause linking with lld to have build issues with various packages. (Notably ncurses)

> so libjemalloc.so when built with pkgsLLVM is not adding `libc++.so`, but one can look at the undefined symbols, `nm -u result/lib/libjemalloc.so` and see that there are undefined symbols that are defined in `libc++.so`. so while checkFlags works, it seems something is off with the build. as noted before, adding `LDFLAGS=-lc++` conditionally to configureFlags would work it is curious why it is not added in the first place.

So add the `LDFLAGS` to both `configureFlags` & `checkFlags`?
