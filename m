From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.*: allow opting in to using lld as the linker
Date: Sun, 15 Jun 2025 20:18:21 +0000
Message-ID: <416089.rc2148815690@nixpkgs.nixlore.dev>
In-Reply-To: <416089.patch.4b155f51cf09@nixpkgs.nixlore.dev>
References: <416089@nixpkgs.nixlore.dev> <416089.patch.4b155f51cf09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416089#discussion_r2148815690
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -426,16 +446,17 @@ let
> [...]
> -    || (
> -      targetPlatform.linker == "bfd"
> -      && (targetCC.bintools.bintools.hasGold or false)
> -      && !targetPlatform.isMusl
> -    );
> +  targetLinker =
> +    if useLdLld then
> +      "${buildTargetLlvmPackages.bintools}/bin/${buildTargetLlvmPackages.bintools.targetPrefix}ld.lld"

Also use `toolPath` for `lld`.
