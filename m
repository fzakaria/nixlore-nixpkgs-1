From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Mon, 28 Apr 2025 08:27:45 +0000
Message-ID: <401798.rc2063168049@nixpkgs.nixlore.dev>
In-Reply-To: <401798.rc2061094445@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev> <401798.rc2061094445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#discussion_r2063168049
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -0,0 +1,473 @@
> [...]
> +        DB_NAME = mkDefault "lasuite-docs";
> +        DB_USER = mkDefault "lasuite-docs";
> +        DB_HOST = mkDefault "/run/postgresql";
> +      })
> +      // (optionalAttrs cfg.redis.createLocally {
> +        REDIS_URL = mkDefault "unix://${config.services.redis.servers.lasuite-docs.unixSocket}?db=1";
> +        CELERY_BROKER_URL = mkDefault "redis+socket://${config.services.redis.servers.lasuite-docs.unixSocket}?db=2";
> +      });

So should the `services.lasuite-docs.settings` be a submodule with a freeformType of `attrsOf ...` ?
