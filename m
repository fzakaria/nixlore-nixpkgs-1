From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lasuite-meet: init
Date: Mon, 19 May 2025 19:31:32 +0000
Message-ID: <407742.rc2096360064@nixpkgs.nixlore.dev>
In-Reply-To: <407742.patch.15f71480e24a@nixpkgs.nixlore.dev>
References: <407742@nixpkgs.nixlore.dev> <407742.patch.15f71480e24a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407742#discussion_r2096360064
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-meet.nix b/nixos/modules/services/web-apps/lasuite-meet.nix
> @@ -0,0 +1,443 @@
> [...]
> +            description = "URL of the redis backend";
> +          };
> +
> +          CELERY_BROKER_URL = mkOption {
> +            type = types.nullOr types.str;
> +            default =
> +              if cfg.redis.createLocally then
> +                "redis+socket://${config.services.redis.servers.lasuite-meet.unixSocket}?db=2"

Why db=2?
