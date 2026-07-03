From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.*: allow opting in to using lld as the linker
Date: Fri, 03 Jul 2026 10:53:19 +0000
Message-ID: <416089.rc3519372531@nixpkgs.nixlore.dev>
In-Reply-To: <416089.rc2148816133@nixpkgs.nixlore.dev>
References: <416089@nixpkgs.nixlore.dev> <416089.rc2148816133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416089#discussion_r3519372531
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -459,7 +459,8 @@ let
>      )
>      ++ setupHaskellDepends
>      ++ collectedToolDepends
> -    ++ optional stdenv.hostPlatform.isGhcjs nodejs;
> +    ++ optional stdenv.hostPlatform.isGhcjs nodejs
> +    ++ optional (ghc.useLdLld or false) buildPackages.llvmPackages.bintools;

This came up again on https://gitlab.haskell.org/ghc/ghc/-/issues/21830 and that confirms that gcc will not use the absolute path that we provide it and will still expect things to be on the PATH
