From: "moonshxne" <moonshxne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Changes to build GHC 9.8 (and HLS) on `aarch64-darwin`
Date: Tue, 12 Dec 2023 05:01:23 +0000
Message-ID: <273710.rc1423405413@nixpkgs.nixlore.dev>
In-Reply-To: <273710.patch.c238ff1fff06@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev> <273710.patch.c238ff1fff06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710#discussion_r1423405413
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
> @@ -48,27 +49,119 @@ self: super: {
> [...]
> +  tagged = super.tagged_0_8_8;
> +  tasty-hspec = super.tasty-hspec_1_2_0_4;
> +  th-abstraction = super.th-abstraction_0_6_0_0;
> +
> +  cabal-fmt =
> +    if pkgs.stdenv.targetPlatform.isDarwin && pkgs.stdenv.targetPlatform.isAarch64 then
> +      overrideCabal (drv: {
> +        enableSeparateBinOutput = false;

Encountered https://github.com/NixOS/nixpkgs/issues/140774 but for `cabal-fmt` and setting `enableSeparateBinOutput` actually worked. Not sure if this is cause for concern?
