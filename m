From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Mon, 08 Jul 2024 17:24:24 +0000
Message-ID: <324127.rc1669017279@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1669017279
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -0,0 +1,247 @@
> [...]
> +        REDIS_HOSTNAME = cfg.redis.host;
> +        HOST = cfg.host;
> +        IMMICH_PORT = toString cfg.port;
> +        IMMICH_MEDIA_LOCATION = cfg.mediaLocation;
> +      } cfg.environment ];
> +
> +      serviceConfig = commonServiceConfig // {
> +        ExecStart = "${cfg.package}/bin/server";

```suggestion
        ExecStart = lib.getExe' cfg.package "server";
```
