From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Thu, 12 Jun 2025 10:25:11 +0000
Message-ID: <407920.rc2142293838@nixpkgs.nixlore.dev>
In-Reply-To: <407920.rc2140913739@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev> <407920.rc2140913739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#discussion_r2142293838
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

Well, at this stage I can't really tell whether I had to reintroduce this because omnigres' build system is at fault - or because I'm still doing something wrong with this correctness fix. The fact that `python3Packages.pgvector` breaks with something similar is an indication, that I might still be missing something.

So, my goal is to find the problem there, eventually, and then see what remains. Can we then remove the cmake flags? Maybe even the pathsToLink? I can't tell right now, but I won't abandon the PR, yet :)
