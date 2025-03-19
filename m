From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Wed, 19 Mar 2025 20:13:04 +0000
Message-ID: <386167.rc2004210522@nixpkgs.nixlore.dev>
In-Reply-To: <386167.rc1998795264@nixpkgs.nixlore.dev>
References: <386167@nixpkgs.nixlore.dev> <386167.rc1998795264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386167#discussion_r2004210522
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tandoor-recipes.nix b/nixos/modules/services/misc/tandoor-recipes.nix
> @@ -7,14 +7,26 @@
> [...]
>    # SECRET_KEY through an env file
>    env =
>      {
>        GUNICORN_CMD_ARGS = "--bind=${cfg.address}:${toString cfg.port}";
>        DEBUG = "0";
>        DEBUG_TOOLBAR = "0";
> -      MEDIA_ROOT = "/var/lib/tandoor-recipes";
> +      MEDIA_ROOT = mediaRoot;

As far as I remember, `if-then-else` is prone to infinite recursions in NixOS modules.

See https://wiki.nixos.org/wiki/The_Nix_Language_versus_the_NixOS_Module_System#If-then
