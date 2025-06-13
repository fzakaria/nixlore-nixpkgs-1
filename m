From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Fri, 13 Jun 2025 19:27:16 +0000
Message-ID: <407920.rc2145929284@nixpkgs.nixlore.dev>
In-Reply-To: <407920.rc2140913739@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev> <407920.rc2140913739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#discussion_r2145929284
X-GitHub-Login: Ma27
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

I think I owe you an apology: to me, the previous comments read as if the plan was to go with both the CMake flags and the changes to the postgresql build-system (+finding a fix for pgvector) which I do think is a bad idea for the reasons outlined above.

I do agree that doing this fix is valid, but I'd like to only see it in nixpkgs if the fix is actualyl solving the problem (this is especially true for the `pathsToLink`-part).

If that was the plan all along, then go ahead ;)
