From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-land: init at 0.19.4
Date: Thu, 16 Nov 2023 08:05:22 +0000
Message-ID: <267725.rc1395294802@nixpkgs.nixlore.dev>
In-Reply-To: <267725.rc1395221424@nixpkgs.nixlore.dev>
References: <267725@nixpkgs.nixlore.dev> <267725.rc1395221424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267725#discussion_r1395294802
X-GitHub-Login: zupo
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

Bah that's an artifact from copy/pasting the definition from `elm-spa` in the same file. I'll remove it. Thanks for catching it!
