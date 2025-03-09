From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.miso-examples: build with js backend
Date: Sun, 09 Mar 2025 11:42:16 +0000
Message-ID: <380737.rc1986300514@nixpkgs.nixlore.dev>
In-Reply-To: <380737.patch.7a25c988dbf2@nixpkgs.nixlore.dev>
References: <380737@nixpkgs.nixlore.dev> <380737.patch.7a25c988dbf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380737#discussion_r1986300514
X-GitHub-Login: maralorn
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

Do you mind adding a comment here? I have no clue what this is achieving.
