From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Mon, 17 Mar 2025 14:44:18 +0000
Message-ID: <386167.rc1998912948@nixpkgs.nixlore.dev>
In-Reply-To: <386167.rc1998795264@nixpkgs.nixlore.dev>
References: <386167@nixpkgs.nixlore.dev> <386167.rc1998795264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386167#discussion_r1998912948
X-GitHub-Login: ambroisie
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

Admittedly, it's only a security risk if the DB backend is SQLite, but it could have been migrated and have a left-over file, etc...
