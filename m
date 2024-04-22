From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Fix compiler-rt missing sanitizers when using useLLVM
Date: Mon, 22 Apr 2024 16:24:52 +0000
Message-ID: <297144.rc1575040804@nixpkgs.nixlore.dev>
In-Reply-To: <297144.patch.344902e09835@nixpkgs.nixlore.dev>
References: <297144@nixpkgs.nixlore.dev> <297144.patch.344902e09835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297144#discussion_r1575040804
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -71,16 +72,21 @@ stdenv.mkDerivation ({
> [...]
> +    "-DSANITIZER_CXX_ABI_LIBNAME=libcxxabi"
> +    "-DCOMPILER_RT_USE_BUILTINS_LIBRARY=ON"
> +  ] ++ lib.optionals (useLLVM && haveLibc) [
> +    "-DCOMPILER_RT_BUILD_SANITIZERS=ON"
> +    "-DCOMPILER_RT_BUILD_PROFILE=ON"
> +  ] ++ lib.optionals ((useLLVM && !haveLibc) || bareMetal || isMusl || isDarwinStatic) [
>      "-DCOMPILER_RT_BUILD_SANITIZERS=OFF"
> +    "-DCOMPILER_RT_BUILD_PROFILE=OFF"

For stuff like this, we're probably best of transitioning to
```nix
(lib.cmakeBool "COMPILER_RT_BUILD_SANITIZERS" condition-for-sanitizers)
(lib.cmakeBool "COMPILER_RT_BUILD_PROFILE" condition-for-profile)
```
i.e. instead of conditionally passing flags, we should always pass flags, and conditionally set the values the flags specify.
