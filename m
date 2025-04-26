From: "qvalentin" <qvalentin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sat, 26 Apr 2025 19:08:55 +0000
Message-ID: <394621.rc2061549204@nixpkgs.nixlore.dev>
In-Reply-To: <394621.rc2030124322@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.rc2030124322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2061549204
X-GitHub-Login: qvalentin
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

Seems like this is not supported by prisma (https://github.com/sfackler/rust-postgres/issues/729).

If there is no feasible way to construct the env variables from both the password file and the options, the user would have to enter the whole connection string in the password file and not use the other cfg.database.* parameters.
