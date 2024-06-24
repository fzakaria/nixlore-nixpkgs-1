From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.safe-exceptions: fix strictDeps build
Date: Mon, 24 Jun 2024 18:42:58 +0000
Message-ID: <322008.rc1651471294@nixpkgs.nixlore.dev>
In-Reply-To: <322008.rc1650157858@nixpkgs.nixlore.dev>
References: <322008@nixpkgs.nixlore.dev> <322008.rc1650157858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322008#discussion_r1651471294
X-GitHub-Login: erdnaxe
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

Thank you for your help! `testHaskellDepends` was not working, but `testToolDepends` is.
