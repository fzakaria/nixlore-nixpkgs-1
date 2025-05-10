From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Sat, 10 May 2025 07:55:59 +0000
Message-ID: <403645.rc2083006684@nixpkgs.nixlore.dev>
In-Reply-To: <403645.patch.9656e1aa9d46@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev> <403645.patch.9656e1aa9d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#discussion_r2083006684
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -862,11 +830,66 @@ in
> [...]
> +      path = [ cfg.finalPackage ];
> +      environment.PGPORT = builtins.toString cfg.settings.port;
> +
> +      # Wait for PostgreSQL to be ready to accept connections.
> +      script =
> +        ''
> +          while ! psql -d postgres -c 'DO $$ BEGIN IF pg_is_in_recovery() THEN RAISE read_only_sql_transaction; END IF; END$$;' 2> /dev/null; do
> +              if ! systemctl is-active --quiet postgresql.service; then exit 1; fi

Doesn't this need a `config.systemd.package` in `path`?

I'm wondering if it'd make sense to actually wait for something where we can reasonably test this, even if this means waiting for pgbackrest[1]. I read over this three times before noticing it.

[1] damn it, that means we have a cyclic dependency, right?
