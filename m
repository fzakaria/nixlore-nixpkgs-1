From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.reflex-dom: fix eval on js backend
Date: Thu, 25 Jul 2024 20:59:09 +0000
Message-ID: <329197.rc1692116204@nixpkgs.nixlore.dev>
In-Reply-To: <329197.patch.b7903bfec97a@nixpkgs.nixlore.dev>
References: <329197@nixpkgs.nixlore.dev> <329197.patch.b7903bfec97a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329197#discussion_r1692116204
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -341,8 +341,9 @@ self: super: ({
>      libraryFrameworkDepends = with pkgs.buildPackages.darwin.apple_sdk.frameworks; [ Cocoa WebKit ];
>      libraryHaskellDepends = with self; [ aeson data-default jsaddle ]; # cabal2nix doesn't add darwin-only deps
>    }) super.jsaddle-wkwebview;
> +
>    reflex-dom = overrideCabal (drv: {
> -    libraryHaskellDepends = with self; [ base bytestring jsaddle-wkwebview reflex reflex-dom-core text ]; # cabal2nix doesn't add darwin-only deps
> +    libraryHaskellDepends = with self; [ jsaddle-wkwebview reflex reflex-dom-core ]; # cabal2nix doesn't add darwin-only deps

Use the `addExtraLibrary` helper instead.
