From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Sun, 04 May 2025 21:18:19 +0000
Message-ID: <404027.rc2072716608@nixpkgs.nixlore.dev>
In-Reply-To: <404027.rc2072582553@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.rc2072582553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2072716608
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,87 @@
> [...]
> +    zlib
> +  ];
> +
> +  cmakeFlags = [
> +     "-DCMAKE_BUILD_TYPE=Release"
> +     "-DNETCAT=${netcat}/bin/nc"
> +     "-DOPENSSL_CONFIGURED=1"
> +     "-DPG_CONFIG=${postgresql}/bin/pg_config"

Omnigres build system builds Postgres in-tree by default. It needs `-DPG_CONFIG=/path/to/pg_config` to signal use of specific `pg_config`
