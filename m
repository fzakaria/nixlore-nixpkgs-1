From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{20,21,git}.compiler-rt: no fmv on aarch64 without libc
Date: Fri, 15 Aug 2025 07:31:45 +0000
Message-ID: <409265.rc2278458079@nixpkgs.nixlore.dev>
In-Reply-To: <409265.patch.ded560caff58@nixpkgs.nixlore.dev>
References: <409265@nixpkgs.nixlore.dev> <409265.patch.ded560caff58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409265#discussion_r2278458079
X-GitHub-Login: alyssais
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

Based on the explanation in the commit message, wouldn't this also be required for `!useLLVM`?
