From: "SamirTalwar" <SamirTalwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.ghc910: overrides for cabal-install and haskell-language-server.
Date: Thu, 22 Aug 2024 22:36:08 +0000
Message-ID: <336630.rc1728004133@nixpkgs.nixlore.dev>
In-Reply-To: <336630.rc1728000043@nixpkgs.nixlore.dev>
References: <336630@nixpkgs.nixlore.dev> <336630.rc1728000043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336630#discussion_r1728004133
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
> @@ -14,7 +16,7 @@ self: super: {
>    base = null;
>    binary = null;
>    bytestring = null;
> -  Cabal = null;
> +  Cabal = doDistribute self.Cabal_3_12_1_0; # GHC ships with Cabal 3.12.0.0, but there is no corresponding cabal-install

Oh, that's a much better idea. I needed it for `cabal-install-solver`.

Looks like these overrides in `configuration-common.nix` only apply if we're working with GHC <= 9.10. When I apply them to GHC 9.10.1 too, it seems to fix the issue so we don't need this `Cabal` override.

Any objection to me removing this line?

https://github.com/NixOS/nixpkgs/blob/5de1564aed415bf9d0f281461babc2d101dd49ff/pkgs/development/haskell-modules/configuration-common.nix#L55
