From: "qvalentin" <qvalentin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Thu, 10 Apr 2025 19:27:08 +0000
Message-ID: <394621.rc2038154352@nixpkgs.nixlore.dev>
In-Reply-To: <394621.patch.a97b339de864@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.patch.a97b339de864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2038154352
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/spliit.nix b/nixos/modules/services/web-apps/spliit.nix
> @@ -0,0 +1,208 @@
> [...]
> +        DATABASE_PASSWORD="$(cat ${cfg.database.passwordFile})"
> +
> +        POSTGRES_PRISMA_URL="postgresql://${cfg.database.user}:$DATABASE_PASSWORD@${cfg.database.name}?host=${cfg.database.hostname}:${toString cfg.database.port}";
> +
> +        echo -n "POSTGRES_PRISMA_URL=\"$POSTGRES_PRISMA_URL\"" > /run/spliit/.env
> +        echo -n "POSTGRES_URL_NON_POOLING=\"$POSTGRES_PRISMA_URL\"" > /run/spliit/.env
> +      '';
> +

The app gives the warning:
```
Failed to write image to cache S8fJ7l6hAk4Wv4T54G6kEroMfTORQUNkGo4al6dd5YM= Error: ENOENT: no such file or directory, mkdir '/nix/store/w2w22ibczfjndjn7yvd0hg6xzz25ns2r-spliit-1.15.0/.next/cache/images'
```

But it seems like you can not change the directory for nextJS: https://github.com/vercel/next.js/discussions/55928

Any idea how we can resolve this?
