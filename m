From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmp: Portability improvements
Date: Sat, 08 Feb 2025 09:40:02 +0000
Message-ID: <380299.rc1947552293@nixpkgs.nixlore.dev>
In-Reply-To: <380299.patch.d882cebdd695@nixpkgs.nixlore.dev>
References: <380299@nixpkgs.nixlore.dev> <380299.patch.d882cebdd695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380299#discussion_r1947552293
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
> @@ -61,6 +69,10 @@ stdenv.mkDerivation (rec {
>      "-DCLANG_TOOL=${clang-unwrapped}/bin/clang"
>      "-DOPT_TOOL=${llvm}/bin/opt"
>      "-DLINK_TOOL=${llvm}/bin/llvm-link"
> +  ] ++ [
> +    (lib.cmakeBool "LIBOMP_ENABLE_SHARED" (!stdenv.hostPlatform.isStatic && stdenv.hostPlatform.hasSharedLibraries))
> +    (lib.cmakeBool "LIBOMP_OMPD_SUPPORT" ompdSupport)
> +    (lib.cmakeBool "LIBOMP_OMPD_GDB_SUPPORT" ompdGdbSupport)

Usually we'd put flags that aren't behind an `optionals` like these ones before the optional ones.
