From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ejabberd: configDir, other tweaks
Date: Sat, 15 Feb 2025 07:47:50 +0000
Message-ID: <361174.rc1957063189@nixpkgs.nixlore.dev>
In-Reply-To: <361174.rc1903845577@nixpkgs.nixlore.dev>
References: <361174@nixpkgs.nixlore.dev> <361174.rc1903845577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361174#discussion_r1957063189
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ejabberd.nix b/nixos/modules/services/networking/ejabberd.nix
> @@ -8,7 +8,16 @@ let
> [...]
> +  package = cfg.package.override ({
> +    withImagemagick = cfg.imagemagick;
> +  }
> +    // lib.optionalAttrs (lib.elem "mysql" cfg.extraDatabaseProviders) { withMysql = true; }
> +    // lib.optionalAttrs (lib.elem "postgresql" cfg.extraDatabaseProviders) { withPgsql = true; }
> +    // lib.optionalAttrs (lib.elem "redis" cfg.extraDatabaseProviders) { withRedis = true; }
> +    // lib.optionalAttrs (lib.elem "sqlite" cfg.extraDatabaseProviders) { withSqlite = true; }
> +  );

Nah, I don’t like this when we could fix the syntax to be both more in line with English as well as a majority of the Nixpkgs variables (`fromJSON`, `toYAML`, `importTOML`, `manualHTML`, `escapeXML`, `isJavaScript`, `isBSD`, `createLocalPostgreSQL`, `useSharedSQLite`, & so on)… I think we are the only one using `withPsql` instead of `withPostgres` or `withPostgreSQL`
