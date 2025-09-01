From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{20,21,git}.compiler-rt: no fmv on aarch64 without libc
Date: Mon, 01 Sep 2025 10:58:48 +0000
Message-ID: <409265.rc2313635876@nixpkgs.nixlore.dev>
In-Reply-To: <409265.rc2278458079@nixpkgs.nixlore.dev>
References: <409265@nixpkgs.nixlore.dev> <409265.rc2278458079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409265#discussion_r2313635876
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -244,6 +244,10 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optionals (noSanitizers && lib.versionAtLeast release_version "19") [
>      (lib.cmakeBool "COMPILER_RT_BUILD_CTX_PROFILE" false)
>    ]
> +  ++
> +    lib.optional (useLLVM && stdenv.hostPlatform.isAarch64 && !haveLibc)

```
$ nix eval nixpkgs#llvmPackages.compiler-rt-no-libc.stdenv.hostPlatform.useLLVM
false
```

I believe this package would fail to build unless FMV is disabled. Whether anyone is trying to build it or not is another matter.
