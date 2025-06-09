From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Mon, 09 Jun 2025 19:49:06 +0000
Message-ID: <403645.rc2136385903@nixpkgs.nixlore.dev>
In-Reply-To: <403645.rc2090626333@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev> <403645.rc2090626333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#discussion_r2136385903
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -872,11 +840,74 @@ in
> [...]
> +              SELECT pg_is_in_recovery() \gset
> +              \if :pg_is_in_recovery
> +              \i still-recovering
> +              \endif
> +            EOF
> +          }
> +          while ! check-connection 2> /dev/null; do
> +              if ! systemctl is-active --quiet postgresql.service; then exit 1; fi

So, I can still reproduce this downstream (internal project). The difference seems to be, that I hacked the same wait-script onto existing services in a `ExecStartPre`. So those don't run with the `postgresql.service`'s configuration - but even more hardening. I assume this comes up with `DynamicUser = true` (which in turns enables more hardening)...

Tested and confirmed: When I changed the while loop to `while true;` and the `serviceConfig` to `DynamicUser = true;`, removing `User` and `Group` - then I get the same error when running `nixosTests.pgbackrest`.

So, this doesn't apply for our case here, because `postgresql-setup` isn't hardened that much (not at all, actually..., but it doesn't really need to be (?)).
