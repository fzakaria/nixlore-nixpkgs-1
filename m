From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages.pg_config: fix paths
Date: Sun, 06 Jul 2025 16:00:19 +0000
Message-ID: <419486.rc2188427891@nixpkgs.nixlore.dev>
In-Reply-To: <419486.patch.9a146d12448f@nixpkgs.nixlore.dev>
References: <419486@nixpkgs.nixlore.dev> <419486.patch.9a146d12448f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419486#discussion_r2188427891
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -610,66 +610,78 @@ let
> [...]
> +          ''
> +            wrapProgram "$out/bin/postgres" ${lib.concatStringsSep " " args}
> +
> +            mkdir -p "$out/nix-support"
> +            substitute "${lib.getDev postgresql}/nix-support/pg_config.env" "$out/nix-support/pg_config.env" \
> +              --replace-fail "${postgresql}" "$out" \
> +              --replace-fail "${postgresql.man}" "$out"
> +          '';

We can't keep `pg_config.env` around in the default output of `withPackages`. Instead this must be in a `dev` output, too. That's where all the references come from.

Will fix.
