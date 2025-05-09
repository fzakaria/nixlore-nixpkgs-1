From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Fri, 09 May 2025 12:39:04 +0000
Message-ID: <403645.rc2081586095@nixpkgs.nixlore.dev>
In-Reply-To: <403645.rc2081242796@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev> <403645.rc2081242796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#discussion_r2081586095
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -862,11 +830,66 @@ in
> [...]
> +
> +      path = [ cfg.finalPackage ];
> +      environment.PGPORT = builtins.toString cfg.settings.port;
> +
> +      # Wait for PostgreSQL to be ready to accept connections.
> +      script =
> +        ''
> +          while ! psql -d postgres -c "" 2> /dev/null; do

I added a fix for the recovery issue now, too. There is no test for it, because I tested it with the pgbackrest module from #404384. Right now, it's hard to replicate a recovery scenario without that.

We can add the test part in, once both PRs are merged.
