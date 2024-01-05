From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Fri, 05 Jan 2024 10:17:05 +0000
Message-ID: <278454.rc1442705211@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1442705211
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,145 @@
> [...]
> +        # Data directory defined by systemd service
> +        MEALIE_LOG_FILE = "/var/log/mealie/mealie.log";
> +        ALEMBIC_CONFIG_FPATH="/var/lib/mealie/alembic.ini";
> +
> +        # Configuration from module
> +        LOG_LEVEL = cfg.logLevel;
> +        API_PORT = builtins.toString cfg.port;
> +        BASE_URL = "${cfg.protocol}://${cfg.host}:${builtins.toString cfg.port}";

What if I wanted to have a `BASE_URL` without a port (for example if I have a reverse proxy in front of my service).

Instead of having `protocol`, `host`, `port`, `url_host`, etc... I would have those options:

* `port` and `listenAddress`, which configure `gunicorn` (`-b ${cfg.listenAddress}:${builtins.toString cfg.port}`).
* `BASE_URL` can be configured through `extraConfig` (the same argument holds for `logLevel` as well...).

So actually, I would remove the `BASE_URL` and `LOG_LEVEL` options (`mealie` already has defaults for them).
