From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 00:18:26 +0000
Message-ID: <365057.rc1927914698@nixpkgs.nixlore.dev>
In-Reply-To: <365057.r2571279521@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.r2571279521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927914698
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -92,22 +91,22 @@ stdenv.mkDerivation {
>      "-DCMAKE_ASM_COMPILER_TARGET=${stdenv.hostPlatform.config}"
>    ] ++ lib.optionals (haveLibc && stdenv.hostPlatform.libc == "glibc") [
>      "-DSANITIZER_COMMON_CFLAGS=-I${libxcrypt}/include"
> -  ] ++ lib.optionals (useLLVM && haveLibc && stdenv.cc.libcxx == libcxx) [
> +  ] ++ lib.optionals (stdenv.hostPlatform.cxxlib == "libcxx" && haveLibc && stdenv.cc.libcxx == libcxx && !stdenv.hostPlatform.isDarwin) [

Is it actually right for these to skip Darwin? cc @reckenrode

This will presumably want to look at `cxxrtlib` given the `libcxxabi` references below.
