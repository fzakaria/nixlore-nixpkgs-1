From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Fri, 09 May 2025 13:12:29 +0000
Message-ID: <403645.rc2081638502@nixpkgs.nixlore.dev>
In-Reply-To: <403645.patch.9656e1aa9d46@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev> <403645.patch.9656e1aa9d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#discussion_r2081638502
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -850,7 +850,7 @@ in
>        # Wait for PostgreSQL to be ready to accept connections.
>        script =
>          ''
> -          while ! psql -d postgres -c "" 2> /dev/null; do
> +          while ! psql -d postgres -c 'DO $$ BEGIN IF pg_is_in_recovery() THEN RAISE read_only_sql_transaction; END IF; END$$;' 2> /dev/null; do

While this works, it's a bit annoying because the server log is spammed with those errors raised here.

It would be better to find a way that takes the boolean result of `pg_is_in_recovery()` and only fails the `psql` script on the client side, thus avoiding the log spam.
