From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glitchtip: add nginx options
Date: Sun, 13 Jul 2025 22:02:43 +0000
Message-ID: <421466.rc2203536980@nixpkgs.nixlore.dev>
In-Reply-To: <421466.patch.d3044f8b449a@nixpkgs.nixlore.dev>
References: <421466@nixpkgs.nixlore.dev> <421466.patch.d3044f8b449a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421466#discussion_r2203536980
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glitchtip.nix b/nixos/modules/services/web-apps/glitchtip.nix
> @@ -154,37 +178,37 @@ in
> [...]
> -      DEBUG_TOOLBAR = lib.mkDefault 0;
> -      PYTHONPATH = "${python.pkgs.makePythonPath pkg.propagatedBuildInputs}:${pkg}/lib/glitchtip";
> -      DATABASE_URL = lib.mkIf cfg.database.createLocally "postgresql://@/glitchtip";
> -      REDIS_URL = lib.mkIf cfg.redis.createLocally "unix://${config.services.redis.servers.glitchtip.unixSocket}";
> -      CELERY_BROKER_URL = lib.mkIf cfg.redis.createLocally "redis+socket://${config.services.redis.servers.glitchtip.unixSocket}";
> -      GLITCHTIP_VERSION = pkg.version;
> +    warnings =
> +      lib.optional (cfg.nginx.createLocally -> (cfg.listenAddress == "127.0.0.1" || cfg.port == "8000"))

```suggestion
      lib.optional (cfg.nginx.enable && (cfg.listenAddress != "127.0.0.1" || cfg.port != "8000"))
```

iiuc the warning should appear if `nginx.enable` is `true` and `listenAddress` or `port` deviate from their defaults (i.e. they are set explicitly)
