From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Fri, 13 Jun 2025 20:53:33 +0000
Message-ID: <407920.rc2146078196@nixpkgs.nixlore.dev>
In-Reply-To: <407920.rc2140913739@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev> <407920.rc2140913739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#discussion_r2146078196
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -48,6 +48,8 @@ postgresqlBuildExtension (finalAttrs: {
>    cmakeFlags = [
>      "-DOPENSSL_CONFIGURED=1"
>      "-DPG_CONFIG=${pgWithExtensions.pg_config}/bin/pg_config"
> +    "-DPostgreSQL_EXTENSION_DIR=${pgWithExtensions}/share/postgresql/extension/"
> +    "-DPostgreSQL_PACKAGE_LIBRARY_DIR=${pgWithExtensions}/lib/"

> We somehow need to pass `-DPostgreSQL_EXTENSION_DIR` and `-DPostgreSQL_PACKAGE_LIBRARY_DIR` even though `pg_config` should return the correct paths. We have a similar failure for pgvector, so _this might be a problem on our side_. We don't know, yet.

Yeah, this was a problem with my change, that should be fixed in the latest push here. I can build both pgvector and omnigres now, without needing the two cmake flags above.

But the copying of symlinks problem still persists, ofc.
