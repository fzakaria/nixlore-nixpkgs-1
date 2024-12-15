From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cubical-mini: init at nightly-20241214
Date: Sun, 15 Dec 2024 23:06:38 +0000
Message-ID: <365340.rc1885922757@nixpkgs.nixlore.dev>
In-Reply-To: <365340.patch.602677cb48ff@nixpkgs.nixlore.dev>
References: <365340@nixpkgs.nixlore.dev> <365340.patch.602677cb48ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365340#discussion_r1885922757
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/cubical-mini/default.nix b/pkgs/development/libraries/agda/cubical-mini/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  buildPhase = ''
> +    export HOME=$TMP
> +    mkdir $HOME/.cabal
> +    touch $HOME/.cabal/config
> +
> +    make

I'm not familiar with this package, so it might not be for the best, but generally if a makefile exists the derivation will call make automatically

Potentially you can setup the cabal folders in `preBuild` and leave the `buildPhase` out
