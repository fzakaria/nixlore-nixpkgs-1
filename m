From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.*: allow opting in to using lld as the linker
Date: Thu, 09 Oct 2025 19:39:33 +0000
Message-ID: <416089.rc2417785226@nixpkgs.nixlore.dev>
In-Reply-To: <416089.rc2148815690@nixpkgs.nixlore.dev>
References: <416089@nixpkgs.nixlore.dev> <416089.rc2148815690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416089#discussion_r2417785226
X-GitHub-Login: TeofilC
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

toolPath currently only takes `cc`. Do you have any preferences here? Should I add another argument for `llvmPackages.bintool` or add that to `cc`?
