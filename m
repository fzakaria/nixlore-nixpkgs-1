From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-land: init at 0.19.4
Date: Thu, 16 Nov 2023 06:48:44 +0000
Message-ID: <267725.rc1395221424@nixpkgs.nixlore.dev>
In-Reply-To: <267725.patch.277fdf720f9b@nixpkgs.nixlore.dev>
References: <267725@nixpkgs.nixlore.dev> <267725.patch.277fdf720f9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267725#discussion_r1395221424
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -274,6 +274,19 @@ in lib.makeScope pkgs.newScope (self: with self; {
>          }
>        );
>  
> +      elm-land = nodePkgs."elm-land".overrideAttrs (
> +        old: {
> +          nativeBuildInputs = (old.nativeBuildInputs or []) ++ [ makeWrapper old.nodejs.pkgs.node-gyp-build ];

I don't understand why this is necessary. Can you briefly explain?
