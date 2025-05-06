From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Tue, 06 May 2025 16:27:15 +0000
Message-ID: <404027.rc2075850417@nixpkgs.nixlore.dev>
In-Reply-To: <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2075850417
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,134 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    "-DNETCAT=${netcat}/bin/nc"
> +    "-DOPENSSL_CONFIGURED=1"
> +    "-DPG_CONFIG=${postgresql.pg_config}/bin/pg_config"
> +    # Can remove this later after hack is deprecated
> +    "-DPostgreSQL_EXTENSION_DIR=${lib.getDev extensions}/share/postgresql/extension"

@wolfgangwalther and this is where the extensions are fetch from. Setting the extension dir like this will make it break during the install phase.
