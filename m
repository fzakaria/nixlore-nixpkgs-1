From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.miso-examples: build with js backend
Date: Mon, 17 Mar 2025 16:59:41 +0000
Message-ID: <380737.rc1999242913@nixpkgs.nixlore.dev>
In-Reply-To: <380737.rc1986300514@nixpkgs.nixlore.dev>
References: <380737@nixpkgs.nixlore.dev> <380737.rc1986300514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380737#discussion_r1999242913
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
> @@ -24,6 +24,10 @@ with haskellLib;
>    ghcjs-dom-javascript = addBuildDepend self.ghcjs-base super.ghcjs-dom-javascript;
>    jsaddle = addBuildDepend self.ghcjs-base super.jsaddle;
>    jsaddle-dom = addBuildDepend self.ghcjs-base super.jsaddle-dom;
> +  jsaddle-warp = overrideCabal (drv: {
> +    libraryHaskellDepends = [ ];
> +    testHaskellDepends = [ ];
> +  }) super.jsaddle-warp;

Same as almost everything in this file: https://github.com/NixOS/nixpkgs/blob/465ba967e2c5c17724d54450cc178bbd52b96165/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix#L9

The only exception is the `disableParallelBuilding` overrides, which are currently needed for 9.8 and 9.10. 

Maybe the two override groups can be split more clearly?
