From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.libcxx: include libcxxabi within libcxx
Date: Sun, 28 Apr 2024 22:01:15 +0000
Message-ID: <307184.rc1582404828@nixpkgs.nixlore.dev>
In-Reply-To: <307184.rc1582253368@nixpkgs.nixlore.dev>
References: <307184@nixpkgs.nixlore.dev> <307184.rc1582253368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307184#discussion_r1582404828
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -123,9 +129,28 @@ stdenv.mkDerivation (rec {
> [...]
> -  postInstall = lib.optionalString (cxxabi != null) ''
> +  postInstall = ''
> +    libcxxabi=$out/lib/libc++abi.a
> +  '' + lib.optionalString (cxxabi != null) ''
>      lndir ${lib.getDev cxxabi}/include $dev/include/c++/v1
>      lndir ${lib.getLib cxxabi}/lib $out/lib
> +    libcxxabi=$out/lib/lib${cxxabi.libName}.a
> +  '' + lib.optionalString (!lib.versionAtLeast release_version "16") ''

`cxxabi != null` is true for freebsd. `nix-build -A pkgsCross.x86_64-freebsd.llvmPackages_17.libcxx` tho need to modify libcxxrt to something like PR https://github.com/NixOS/nixpkgs/pull/306238 so libcxxrt.a exists in the non pkgsStatic case (no idea if freebsd works under pkgsStatic).

however, it seems like change https://github.com/NixOS/nixpkgs/pull/305864 broke the freebsd eval

to drop into a freebsd builder to try linking / building hello.cxx by hand do something like.

`nix-shell  --expr 'with import ./. {}; pkgsCross.x86_64-freebsd.stdenv.mkDerivation { name = "abc"; }'` once the eval is fixed.

AFAIK even if you get freebsd to build, the libc it generates segfaults when used on actual freebsd, but maybe that will be fixed soon.
