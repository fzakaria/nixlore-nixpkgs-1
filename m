From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: add option services.redis.servers.*.group
Date: Sun, 29 Sep 2024 16:54:05 +0000
Message-ID: <345327.rc1780086757@nixpkgs.nixlore.dev>
In-Reply-To: <345327.patch.cb31bd475548@nixpkgs.nixlore.dev>
References: <345327@nixpkgs.nixlore.dev> <345327.patch.cb31bd475548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345327#discussion_r1780086757
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -72,7 +72,27 @@ in {
> [...]
> +                created on system activation, otherwise you are responsible for
> +                ensuring the user exists before the redis service starts.
> +              '';
> +            };
> +
> +            group = mkOption {
> +              type = types.str;
> +              default = config.user;

`default = redisName name;` might be preferable - but that would change the group for existing configurations that set `user`.
