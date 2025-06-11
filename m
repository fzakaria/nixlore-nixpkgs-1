From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Wed, 11 Jun 2025 19:26:55 +0000
Message-ID: <407920.rc2140913739@nixpkgs.nixlore.dev>
In-Reply-To: <407920.patch.2b874ec5f715@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev> <407920.patch.2b874ec5f715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#discussion_r2140913739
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

I thought these were supposed to disappear?

EDIT: OK, I missed the part from your previosu comment.
But I must ask: why bother? It looks like we end up with the exact same state as before, but with package-specific hacks in our builder. At this stage I wonder if it's preferable to let upstream figure out how to fix their build-system and then we can apply the correctness-fix, but without the pathsToLink-hacks.

Right now this is effectively dead code from the beginning and if omnigres stays that way, it's always kinda undefined if we can kill it in the future or not (which is exactly what I don't want for e.g. the pathsToLInk stuff).
