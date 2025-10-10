From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.*: allow opting in to using lld as the linker
Date: Fri, 10 Oct 2025 17:36:54 +0000
Message-ID: <416089.rc2421392088@nixpkgs.nixlore.dev>
In-Reply-To: <416089.rc2148816133@nixpkgs.nixlore.dev>
References: <416089@nixpkgs.nixlore.dev> <416089.rc2148816133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416089#discussion_r2421392088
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

I think I can see why this is failing. We specify the absolute path to our linker in the settings file, and sometimes GHC uses that, but often GHC links by calling the C compiler, eg, with `-fuse-ld=lld` and that will look for lld on the PATH.
