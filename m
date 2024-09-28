From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: do not set services.redis.servers.immich.user
Date: Sat, 28 Sep 2024 21:16:24 +0000
Message-ID: <345126.rc1779757274@nixpkgs.nixlore.dev>
In-Reply-To: <345126.rc1779661130@nixpkgs.nixlore.dev>
References: <345126@nixpkgs.nixlore.dev> <345126.rc1779661130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345126#discussion_r1779757274
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -281,6 +280,9 @@ in
>          RuntimeDirectory = "immich";
>          User = cfg.user;
>          Group = cfg.group;
> +        SupplementaryGroups =
> +          mkIf (cfg.redis.enable && isRedisUnixSocket)
> +          [ config.services.redis.servers.immich.user ];

I don't like relying on implementation details like this but I don't see an obvious alternative. Please at least add a comment explaining this so that in case this ever breaks future us can quickly figure out why.
