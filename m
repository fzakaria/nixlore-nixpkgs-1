From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Sun, 04 May 2025 21:19:26 +0000
Message-ID: <404027.rc2072716858@nixpkgs.nixlore.dev>
In-Reply-To: <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2072716858
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,118 @@
> [...]
> +  '';
> +
> +  cmakeFlags = [
> +     "-DCMAKE_BUILD_TYPE=Release"
> +     "-DPGVER=${postgresql.version}"
> +     "-DNETCAT=${netcat}/bin/nc"
> +     "-DOPENSSL_CONFIGURED=1"
> +     "-DPG_CONFIG=${postgresql.pg_config}/bin/pg_config"

The intention on Omnigres' side is that only `PG_CONFIG` is necessary for configuring Postges, the rest should be automatically figured out. If it doesn't, I'd love to see where it fails.
