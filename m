From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Mon, 17 Mar 2025 13:57:12 +0000
Message-ID: <386167.rc1998792486@nixpkgs.nixlore.dev>
In-Reply-To: <386167.patch.e63f075ad8e7@nixpkgs.nixlore.dev>
References: <386167@nixpkgs.nixlore.dev> <386167.patch.e63f075ad8e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386167#discussion_r1998792486
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tandoor-recipes.nix b/nixos/modules/services/misc/tandoor-recipes.nix
> @@ -7,14 +7,26 @@
> [...]
>    cfg = config.services.tandoor-recipes;
>    pkg = cfg.package;
> +  stateDir = "/var/lib/tandoor-recipes";
> +  mediaRoot =
> +    if lib.versionAtLeast config.system.stateVersion "25.05" then
> +      "${stateDir}/media"
> +    else if cfg.extraConfig ? MEDIA_ROOT then
> +      cfg.extraConfig.MEDIA_ROOT

This should be the very first case, as it should override any defaults we set.

See my suggestion below which skips all of this
