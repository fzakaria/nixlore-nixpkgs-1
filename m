From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Sat, 10 May 2025 07:41:42 +0000
Message-ID: <403645.rc2083002753@nixpkgs.nixlore.dev>
In-Reply-To: <403645.rc2081638502@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev> <403645.rc2081638502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#discussion_r2083002753
X-GitHub-Login: Ma27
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

Not the nicest approach, but what about a shell functions that returns non-zero if either the psql `SELECT pg_is_in_recover()` invocation fails due to a connection error) or if the returned value is `0`?
