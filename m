From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.*: allow opting in to using lld as the linker
Date: Sun, 15 Jun 2025 20:20:06 +0000
Message-ID: <416089.rc2148816133@nixpkgs.nixlore.dev>
In-Reply-To: <416089.patch.4b155f51cf09@nixpkgs.nixlore.dev>
References: <416089@nixpkgs.nixlore.dev> <416089.patch.4b155f51cf09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416089#discussion_r2148816133
X-GitHub-Login: sternenseemann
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

This shouldn't be necessary. The GHC settings file can hold the absolute path and GHC should use that.
