From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc94: Fix installPhase race
Date: Wed, 04 Jun 2025 23:08:52 +0000
Message-ID: <414063.rc2127575576@nixpkgs.nixlore.dev>
In-Reply-To: <414063.rc2127514243@nixpkgs.nixlore.dev>
References: <414063@nixpkgs.nixlore.dev> <414063.rc2127514243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414063#discussion_r2127575576
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
> @@ -593,6 +593,12 @@ stdenv.mkDerivation (
>      # Hydra which already warrants a significant speedup
>      requiredSystemFeatures = [ "big-parallel" ];
>  
> +    # Install occasionally fails due to a race condition in minimal builds.
> +    # See https://hydra.nixos.org/build/299142554/nixlog/48

:/

Is there anything else I can link to?
Or perhaps I should copy 1 or 2 relevant lines?
