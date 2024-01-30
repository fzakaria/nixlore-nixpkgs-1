From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/db-rest: init
Date: Tue, 30 Jan 2024 18:42:38 +0000
Message-ID: <268133.rc1471773076@nixpkgs.nixlore.dev>
In-Reply-To: <268133.patch.8785ef0a2d4d@nixpkgs.nixlore.dev>
References: <268133@nixpkgs.nixlore.dev> <268133.patch.8785ef0a2d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268133#discussion_r1471773076
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/db-rest.nix b/nixos/modules/services/misc/db-rest.nix
> @@ -0,0 +1,187 @@
> [...]
> +      (lib.mkIf cfg.redis.createLocally {${cfg.user}.extraGroups = [ "redis-db-rest" ];})
> +    ];
> +
> +    users.groups = lib.mkIf (cfg.group == "db-rest") { db-rest = {}; };
> +
> +    services.redis.servers.db-rest = mkIf (cfg.redis.enable && cfg.redis.createLocally) {
> +      enable = true;
> +    };

```suggestion
    services.redis.servers.db-rest.enable = cfg.redis.enable && cfg.redis.createLocally;
```
