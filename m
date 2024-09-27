From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump elmPackages
Date: Fri, 27 Sep 2024 22:51:53 +0000
Message-ID: <344866.rc1779281136@nixpkgs.nixlore.dev>
In-Reply-To: <344866.patch.47c0dbd84e7a@nixpkgs.nixlore.dev>
References: <344866@nixpkgs.nixlore.dev> <344866.patch.47c0dbd84e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344866#discussion_r1779281136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/node/elm-pages/default.nix b/pkgs/development/compilers/elm/packages/node/elm-pages/default.nix
> @@ -1,9 +1,29 @@
> [...]
> +    );
> +in nodePkgs."elm-pages".overrideAttrs (
>    old: {
> +    inherit ESBUILD_BINARY_PATH;
>      nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ makeWrapper old.nodejs.pkgs.node-gyp-build ];
>  
> +    preRebuild = ''
> +      sed -i 's/"esbuild": "0\.19\.12"/"esbuild": "0.21.5"/' package.json

This should use substituteInPlace with --replace-fail
