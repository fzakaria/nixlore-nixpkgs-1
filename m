From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Thu, 08 May 2025 20:30:50 +0000
Message-ID: <404027.rc2080421718@nixpkgs.nixlore.dev>
In-Reply-To: <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2080421718
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,134 @@
> [...]
> +  enableParallelBuilding = true;
> +  doCheck = false;
> +
> +  preConfigure = ''
> +    mkdir -p $out/{lib,share}
> +    cp --no-preserve=mode -rLv ${extensions}/lib/* $out/lib
> +    cp --no-preserve=mode -rLv ${extensions}/share/* $out/share
> +  '';

Is this still needed when you pass `-DPostgreSQL_EXTENSION_DIR`?
