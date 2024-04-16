From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/db-rest: init
Date: Tue, 16 Apr 2024 14:13:46 +0000
Message-ID: <268133.rc1567440919@nixpkgs.nixlore.dev>
In-Reply-To: <268133.patch.8785ef0a2d4d@nixpkgs.nixlore.dev>
References: <268133@nixpkgs.nixlore.dev> <268133.patch.8785ef0a2d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268133#discussion_r1567440919
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/db-rest.nix b/nixos/modules/services/misc/db-rest.nix
> @@ -0,0 +1,182 @@
> [...]
> +            let
> +              username = lib.optionalString (cfg.redis.user != null) (cfg.redis.user);
> +              host = cfg.redis.host;
> +              port = toString cfg.redis.port;
> +              protocol = if cfg.redis.useSSL then "rediss" else "redis";
> +            in
> +            ''
> +              export REDIS_URL="${protocol}://${username}:$(${config.systemd.package}/bin/systemd-creds cat REDIS_PASSWORD)@${host}:${port}"

```suggestion
              export REDIS_URL="${protocol}://${username}:$(${lib.getExe' config.systemd.package "systemd-creds"} cat REDIS_PASSWORD)@${host}:${port}"
```

I do wonder if this can be done any better (especially with respect to escaping), but this is adequate since it won't expose secret on any command lines
