From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{20,21,git}.compiler-rt: no fmv on aarch64 without libc
Date: Thu, 28 Aug 2025 05:05:33 +0000
Message-ID: <409265.rc2306181659@nixpkgs.nixlore.dev>
In-Reply-To: <409265.rc2278458079@nixpkgs.nixlore.dev>
References: <409265@nixpkgs.nixlore.dev> <409265.rc2278458079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409265#discussion_r2306181659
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

`!haveLibc` seems sufficient. The problem occurs if building compiler-rt without libc, which in nixpkgs happens in service of building libc during a `hostPlatform.useLLVM` build. I'm not yet aware of a non-libc usecase for compiler-rt which is `!useLLVM`. You can use some of compiler-rt with `!useLLVM` (the sanitizers live there for example), but those use cases require libc. So I'd concur that `!useLLVM` seems redundant for now unless I've missed something.
