From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Sat, 10 May 2025 08:03:13 +0000
Message-ID: <403645.rc2083011715@nixpkgs.nixlore.dev>
In-Reply-To: <403645.rc2083006684@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev> <403645.rc2083006684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#discussion_r2083011715
X-GitHub-Login: wolfgangwalther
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

No cyclic dependency. The pgBackRest test only breaks if using ensureUsers, but with #404315, we don't need that. The recovery problem then only appears when you have downstream services, which need writes.

So we can do in this order:
- #404315
- #404384
- Add to the pgBackRest tests
- This PR

> Doesn't this need a config.systemd.package in path?

You're probably right. I added the same downstream, and I there I use `${pkgs.systemd}/bin/systemctl`. Probably added this here, after I had already removed the temporary pgBackRest commits for testing from that branch. So we should really test this properly :D
