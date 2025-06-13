From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Fri, 13 Jun 2025 19:39:35 +0000
Message-ID: <407920.rc2145954853@nixpkgs.nixlore.dev>
In-Reply-To: <407920.rc2140913739@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev> <407920.rc2140913739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#discussion_r2145954853
X-GitHub-Login: yrashk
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

Longer term, the need for Omnigres' build environment to do the copying will go away – Postgres 18 seemingly solves the problems of shipping extensions outside of the hard-coded path. However, we still support Postgres 14 and it will take a few years until 18 will be the minimum supported version.

I think for us, a shorter term good solution would be to split building of extensions and their in-source-tree use (for tests and live experiments).

Building Omnigres extensions does not require a copy of the directory. Testing does – but only in the sense that we did not want to pollute the build directory with built artifacts.

Now I wonder if we can reverse on this decision and move the problem into a different place. We can install extensions into the hard-coded directory (returned by pg_config) and add a target to clean it up (perhaps by reinstalling the version of Postgres we prepared).

With respect to Nixpkgs, in this case, as long as the extensions and libdir directories returned by pg_config would be writable, this should work!
