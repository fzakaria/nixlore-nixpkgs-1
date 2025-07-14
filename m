From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: introduce settings and secrets
Date: Mon, 14 Jul 2025 04:54:54 +0000
Message-ID: <424594.rc2203846246@nixpkgs.nixlore.dev>
In-Reply-To: <424594.patch.42a9db201fa3@nixpkgs.nixlore.dev>
References: <424594@nixpkgs.nixlore.dev> <424594.patch.42a9db201fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424594#discussion_r2203846246
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -10,14 +10,23 @@ let
> [...]
> +    if lib.isList v then
> +      lib.concatMapStringsSep "," (lib.generators.mkValueStringDefault { }) v
> +    else
> +      lib.generators.mkValueStringDefault { } v;
> +
>    # We only want to create a Redis and PostgreSQL databases if we're actually going to connect to it local.
>    redisActuallyCreateLocally =
>      cfg.redis.createLocally && (cfg.redis.host == "127.0.0.1" || cfg.redis.enableUnixSocket);

I think need to replace `cfg.redis.host` with `cfg.settings.REDIS_HOST` and so on.
