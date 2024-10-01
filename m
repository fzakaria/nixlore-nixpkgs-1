From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump elmPackages
Date: Tue, 01 Oct 2024 13:30:47 +0000
Message-ID: <344866.rc1782825081@nixpkgs.nixlore.dev>
In-Reply-To: <344866.rc1779281136@nixpkgs.nixlore.dev>
References: <344866@nixpkgs.nixlore.dev> <344866.rc1779281136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344866#discussion_r1782825081
X-GitHub-Login: zupo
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

Done.
