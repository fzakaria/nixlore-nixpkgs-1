From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.safe-exceptions: fix strictDeps build
Date: Sun, 23 Jun 2024 18:22:06 +0000
Message-ID: <322008.rc1650157858@nixpkgs.nixlore.dev>
In-Reply-To: <322008.patch.7a3658245854@nixpkgs.nixlore.dev>
References: <322008@nixpkgs.nixlore.dev> <322008.patch.7a3658245854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322008#discussion_r1650157858
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3135,4 +3135,9 @@ self: super: {
>      hash = "sha256-tFOWpjGmZANC7H82QapZ36raaNWuZ6F3BgjxnfTXpMs=";
>    }) super.proto3-wire;
>  
> +  # Fix strictDeps build error "could not execute: hspec-discover"
> +  safe-exceptions = super.safe-exceptions.overrideAttrs (prevAttrs: {

`overrideAttrs` isn't used elsewhere in this file, instead `overrideCabal` is used instead.
Seems you need to add it to `testHaskellDepends` instead of `nativeBuildInputs` https://github.com/fpco/safe-exceptions/blob/master/test/Spec.hs
