From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add webserver option with caddy
Date: Sun, 23 Feb 2025 21:42:33 +0000
Message-ID: <384565.rc1966897001@nixpkgs.nixlore.dev>
In-Reply-To: <384565.patch.9088ba5b89aa@nixpkgs.nixlore.dev>
References: <384565@nixpkgs.nixlore.dev> <384565.patch.9088ba5b89aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384565#discussion_r1966897001
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1092,8 +1105,8 @@ in {
>              PATH = "/run/wrappers/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/usr/bin:/bin";
>            };
>            settings = mapAttrs (name: mkDefault) {
> -            "listen.owner" = config.services.nginx.user;
> -            "listen.group" = config.services.nginx.group;
> +            "listen.owner" = config.services."${cfg.webserver}".user;
> +            "listen.group" = config.services."${cfg.webserver}".group;

What if it's `null`?
