From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.*: allow opting in to using lld as the linker
Date: Sun, 15 Jun 2025 21:33:38 +0000
Message-ID: <416089.rc2148832873@nixpkgs.nixlore.dev>
In-Reply-To: <416089.rc2148816133@nixpkgs.nixlore.dev>
References: <416089@nixpkgs.nixlore.dev> <416089.rc2148816133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416089#discussion_r2148832873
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

As it stands if remove this line then linking Haskell packages fails. I'm not sure why. If we pick this back up in the future I'll look into it
