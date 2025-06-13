From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Fri, 13 Jun 2025 20:09:12 +0000
Message-ID: <407920.rc2146013673@nixpkgs.nixlore.dev>
In-Reply-To: <407920.rc2140913739@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev> <407920.rc2140913739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#discussion_r2146013673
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

I know, that's what I mean. We're already using that to set the install location. But I don't think omnigres is using this for more than installation, right?

We currently have two issues with omnigres' build:
- We need to force the SHAREDIR returned by `pg_config` to contain proper directories for `/share/postgresql/extensions`, `/share/postgresql/timezonesets` and `/share/postgresql/tsearch_data`, but would like some of them to be **symlinks** only. Right now omnigres seems to **copy the symlink**, and thus ends up with directories into the read-only nix-store. If omnigres' build system would create those directories itself and then *copy the files it needs* (instead of copying the directories, which are symlinks), then this would go away.
- We somehow need to pass `-DPostgreSQL_EXTENSION_DIR` and `-DPostgreSQL_PACKAGE_LIBRARY_DIR` even though `pg_config` should return the correct paths. We have a similar failure for pgvector, so *this might be a problem on our side*. We don't know, yet.

To solve the first problem (bad copying), you proposed to get rid of copying entirely and suggested to instead temporarily install into the paths returned by pg_config. That won't work for us. I suggested to install into the TARGET directories you mentioned - but of course, installing temporarily, then testing, then removing, then installing properly... makes little sense. Thus my question, whether you could first install - and *then* run the tests.

Hope that clears it up?
