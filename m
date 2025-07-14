From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: introduce settings and secrets
Date: Mon, 14 Jul 2025 09:37:14 +0000
Message-ID: <424594.rc2204369911@nixpkgs.nixlore.dev>
In-Reply-To: <424594.rc2203846246@nixpkgs.nixlore.dev>
References: <424594@nixpkgs.nixlore.dev> <424594.rc2203846246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424594#discussion_r2204369911
X-GitHub-Login: erictapen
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

> This would be too much to do in a single PR, so I'd do that iteratively. For now I only migrated LOCAL_DOMAIN and SECRET_KEY_BASE.

See this as a proof of concept that is easy to review and still conveys the idea. Once its merged I'd start migrating the rest.
