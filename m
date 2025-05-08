From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Thu, 08 May 2025 20:20:20 +0000
Message-ID: <404027.rc2080408630@nixpkgs.nixlore.dev>
In-Reply-To: <404027.rc2075845475@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.rc2075845475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2080408630
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,134 @@
> [...]
> +  # TODO: I'll remove this as well, just testing stuff
> +  extensions = buildEnv {
> +    name = "postgresql-custom";
> +    paths = [
> +      postgresql
> +      postgresqlPackages.plpython3
> +    ];
> +  };

You could do that with just `postgresql.withPackages (ps: [ ps.plpython3 ])` - creates the same environment under the hood. And has the advantage that overriding the derivation will work, because you are not depending on `postgresqlPackages` at all.
