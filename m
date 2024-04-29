From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for jsaddle libs
Date: Mon, 29 Apr 2024 21:56:04 +0000
Message-ID: <307853.rc1583827617@nixpkgs.nixlore.dev>
In-Reply-To: <307853.r2029720616@nixpkgs.nixlore.dev>
References: <307853@nixpkgs.nixlore.dev> <307853.r2029720616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307853#discussion_r1583827617
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1377,4 +1377,10 @@ self: super: builtins.intersectAttrs super {
> [...]
>  
>    kmonad = enableSeparateBinOutput super.kmonad;
> +
> +  # cabal lib set as unbuildable in linux so callCabal2nix generates a dummy derivation
> +  jsaddle-wkwebview = overrideCabal (drv: {
> +    libraryFrameworkDepends = with pkgs.buildPackages.darwin.apple_sdk.frameworks; [ Cocoa WebKit ];
> +    libraryHaskellDepends = with self; [ aeson data-default jsaddle ];
> +  }) super.jsaddle-wkwebview;

Hm, this is a corner case I am uncertain about. But I think since this is a platform specific override I’d prefer it to go to `configuration-darwin.nix`. Sorry, for first pointing you to this file.
