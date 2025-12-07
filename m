From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sun, 07 Dec 2025 18:03:36 +0000
Message-ID: <394621.rc2596484549@nixpkgs.nixlore.dev>
In-Reply-To: <394621.rc2038155753@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.rc2038155753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2596484549
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/spliit.nix b/nixos/modules/services/web-apps/spliit.nix
> @@ -0,0 +1,208 @@
> [...]
> +
> +        POSTGRES_PRISMA_URL="postgresql://${cfg.database.user}:$DATABASE_PASSWORD@${cfg.database.name}?host=${cfg.database.hostname}:${toString cfg.database.port}";
> +
> +        echo -n "POSTGRES_PRISMA_URL=\"$POSTGRES_PRISMA_URL\"" > /run/spliit/.env
> +        echo -n "POSTGRES_URL_NON_POOLING=\"$POSTGRES_PRISMA_URL\"" > /run/spliit/.env
> +      '';
> +
> +      serviceConfig = {

This should be patched in our prisma package. See https://github.com/prisma/prisma/issues/17900.
