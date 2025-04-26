From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sat, 26 Apr 2025 17:22:32 +0000
Message-ID: <394621.rc2061497773@nixpkgs.nixlore.dev>
In-Reply-To: <394621.rc2030124322@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.rc2030124322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2061497773
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/spliit.nix b/nixos/modules/services/web-apps/spliit.nix
> @@ -0,0 +1,177 @@
> [...]
> +
> +      preStart = lib.mkIf (cfg.database.passwordFile != null) ''
> +        DATABASE_PASSWORD="$(cat ${cfg.database.passwordFile})"
> +
> +        POSTGRES_PRISMA_URL="postgresql://${cfg.database.user}:$DATABASE_PASSWORD@${cfg.database.name}?host=${cfg.database.hostname}:${toString cfg.database.port}";
> +
> +        echo -n "POSTGRES_PRISMA_URL=\"$POSTGRES_PRISMA_URL\"" > /run/spliit/.env
> +        echo -n "POSTGRES_URL_NON_POOLING=\"$POSTGRES_PRISMA_URL\"" > /run/spliit/.env

You could try whether it supports the `libpq`-standard `.pgpass` file. All tools using `libpq` somewhere under the hood should.

I did the same for PostgREST as a reference: https://github.com/NixOS/nixpkgs/blob/2c2fe779ee845d3fd69c9ea3ca5245489ebaa38e/nixos/modules/services/databases/postgrest.nix#L56-L77
