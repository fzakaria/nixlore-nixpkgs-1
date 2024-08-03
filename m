From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.postgis: enable tests
Date: Sat, 03 Aug 2024 08:39:50 +0000
Message-ID: <331876.rc1702627522@nixpkgs.nixlore.dev>
In-Reply-To: <331876.patch.b023a8a2f162@nixpkgs.nixlore.dev>
References: <331876@nixpkgs.nixlore.dev> <331876.patch.b023a8a2f162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331876#discussion_r1702627522
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
> @@ -19,6 +22,7 @@
>  
>  let
>    gdal = gdalMinimal;
> +  postgresql' = postgresql.override{ libxml2 = (libxml2.override { enableHttp = true;}) ;};

This will cause postgresql to be built twice whenever I build postgis. I don't think we should do it like this.

Edit: Ah, just read this, nvm then.

> I am going to remove all postgresql overrides before merging, it's there for review+testing
