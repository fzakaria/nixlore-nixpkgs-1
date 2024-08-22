From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.ghc910: overrides for cabal-install and haskell-language-server.
Date: Thu, 22 Aug 2024 22:30:26 +0000
Message-ID: <336630.rc1728000043@nixpkgs.nixlore.dev>
In-Reply-To: <336630.patch.5c4430d9afb8@nixpkgs.nixlore.dev>
References: <336630@nixpkgs.nixlore.dev> <336630.patch.5c4430d9afb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336630#discussion_r1728000043
X-GitHub-Login: maralorn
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

We shouldn’t override Cabal globally but only for those packages which can’t build with 3.12.0.

cabal-install already has an override to use Cabal_3_12_1_0 in configuration-common.nix, I think. Why isn’t that enough?
