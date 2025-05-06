From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Tue, 06 May 2025 16:25:31 +0000
Message-ID: <404027.rc2075845475@nixpkgs.nixlore.dev>
In-Reply-To: <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2075845475
X-GitHub-Login: schonfinkel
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

@wolfgangwalther I want some feedback on how to proceed here.

I found out that `plpython3` and `pgcrypto` are required at build time, my idea here is to just merge these derivations and then use the whatever is inside the extensions directory.
