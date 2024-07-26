From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Fri, 26 Jul 2024 08:31:14 +0000
Message-ID: <324127.rc1692703059@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1692703059
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -0,0 +1,283 @@
> [...]
> +          REDIS_HOSTNAME = cfg.redis.host;
> +          HOST = cfg.host;
> +          IMMICH_PORT = toString cfg.port;
> +          IMMICH_MEDIA_LOCATION = cfg.mediaLocation;
> +          IMMICH_MACHINE_LEARNING_URL = "http://localhost:3003";
> +        }
> +        cfg.environment
> +      ];

These should be put into the cfg.environment instead and then simply

```suggestion
      inherit (cfg) environment;
```

This way the user would be able to override and introspect these values.
