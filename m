From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/db-rest: init
Date: Wed, 31 Jan 2024 13:00:22 +0000
Message-ID: <268133.rc1472790097@nixpkgs.nixlore.dev>
In-Reply-To: <268133.rc1471773076@nixpkgs.nixlore.dev>
References: <268133@nixpkgs.nixlore.dev> <268133.rc1471773076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268133#discussion_r1472790097
X-GitHub-Login: NyCodeGHG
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

good catch, thanks
