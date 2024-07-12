From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Fix compiler-rt missing sanitizers when using useLLVM
Date: Fri, 12 Jul 2024 13:48:45 +0000
Message-ID: <297144.rc1675958388@nixpkgs.nixlore.dev>
In-Reply-To: <297144.rc1672960696@nixpkgs.nixlore.dev>
References: <297144@nixpkgs.nixlore.dev> <297144.rc1672960696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297144#discussion_r1675958388
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -82,15 +83,24 @@ stdenv.mkDerivation ({
>      "-DCMAKE_ASM_COMPILER_TARGET=${stdenv.hostPlatform.config}"
>    ] ++ lib.optionals (haveLibc && stdenv.hostPlatform.libc == "glibc") [
>      "-DSANITIZER_COMMON_CFLAGS=-I${libxcrypt}/include"
> -  ] ++ lib.optionals ((useLLVM || bareMetal || isMusl || isAarch64) && (lib.versions.major release_version == "13")) [
> +  ] ++ lib.optionals (useLLVM && haveLibc && stdenv.cc.libcxx == libcxx) [
> +    "-DSANITIZER_CXX_ABI=libcxxabi"

Note then I need to set the type in the variable, `:something` no?

I sort of think it might be best to clean up this flag list an a second PR to staging. My goal here was mainly to avoid a mass rebuild.
