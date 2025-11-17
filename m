From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Mon, 17 Nov 2025 19:39:00 +0000
Message-ID: <423867.rc2535306863@nixpkgs.nixlore.dev>
In-Reply-To: <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2535306863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -0,0 +1,729 @@
> [...]
> +  cfg = config.services.dawarich;
> +  opt = options.services.dawarich;
> +
> +  dataDir = "/var/lib/dawarich";
> +
> +  # We only want to create a Redis and PostgreSQL databases if we're actually going to connect to it local.
> +  redisActuallyCreateLocally =
> +    cfg.redis.createLocally && (cfg.redis.host == "127.0.0.1" || cfg.redis.enableUnixSocket);

Normally we do this the other way around and do a config to configure those locally
