From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMavenPackage: Add `overrideMavenAttrs` function and `buildOffline` documentation
Date: Sat, 23 Nov 2024 13:28:10 +0000
Message-ID: <313152.rc1855194780@nixpkgs.nixlore.dev>
In-Reply-To: <313152.rc1636271697@nixpkgs.nixlore.dev>
References: <313152@nixpkgs.nixlore.dev> <313152.rc1636271697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313152#discussion_r1855194780
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/apache-maven/default.nix b/pkgs/development/tools/build-managers/apache-maven/default.nix
> @@ -35,9 +35,29 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +          (drv // {
> +            overrideMavenAttrs = newArgs: makeOverridableMavenPackage mavenRecipe (overrideWith newArgs);
> +          })
> +        else if builtins.isFunction drv then {
> +          overrideMavenAttrs = newArgs: makeOverridableMavenPackage mavenRecipe (overrideWith newArgs);
> +          __functor = self: drv;
> +        }
> +        else drv;

Done.
