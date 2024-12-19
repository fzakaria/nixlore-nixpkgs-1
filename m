From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cubical-mini: init at nightly-20241214
Date: Thu, 19 Dec 2024 17:15:38 +0000
Message-ID: <365340.rc1892789453@nixpkgs.nixlore.dev>
In-Reply-To: <365340.rc1885920989@nixpkgs.nixlore.dev>
References: <365340@nixpkgs.nixlore.dev> <365340.rc1885920989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365340#discussion_r1892789453
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/cubical-mini/default.nix b/pkgs/development/libraries/agda/cubical-mini/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    ghc
> +    cabal-install
> +  ];
> +
> +  buildPhase = ''
> +    export HOME=$TMP

The point of `preBuild` is generally to allow users to run commands before the `buildPhase`. If we use it ourselves, then if a user tries to override it the package will not build any more. We should just move these commands to `buildPhase`, between `runHook preBuild` and `make`.
