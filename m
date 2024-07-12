From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Fix compiler-rt missing sanitizers when using useLLVM
Date: Fri, 12 Jul 2024 15:41:53 +0000
Message-ID: <297144.rc1676122171@nixpkgs.nixlore.dev>
In-Reply-To: <297144.rc1672960696@nixpkgs.nixlore.dev>
References: <297144@nixpkgs.nixlore.dev> <297144.rc1672960696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297144#discussion_r1676122171
X-GitHub-Login: RossComputerGuy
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

Gotcha, I was thinking of making a PR that would switch over to the functions in lib so we can probably do that all in one go.
