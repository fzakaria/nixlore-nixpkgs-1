From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresqlPackages.pljava:init at version 1.6.7
Date: Mon, 04 Nov 2024 18:40:12 +0000
Message-ID: <353530.rc1828214187@nixpkgs.nixlore.dev>
In-Reply-To: <353530.patch.d16484c38660@nixpkgs.nixlore.dev>
References: <353530@nixpkgs.nixlore.dev> <353530.patch.d16484c38660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353530#discussion_r1828214187
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pljava.nix b/pkgs/servers/sql/postgresql/ext/pljava.nix
> @@ -0,0 +1,55 @@
> [...]
> +      -Dpgconfig.sysconfdir=$out/etc/pljava.policy \
> +      -Dpgconfig.pkglibdir=$out/lib \
> +      -jar $out/pljavabuild/pljava-packaging/target/pljava-pg15.jar
> +    cp $out/share/pljava/* $out/share/postgresql/extension/pljava
> +    cp $out/share/pljava/* $out/share/postgresql/pljava
> +    cp $out/share/extension/*.control $out/share/postgresql/extension
> +    rm -r $out/pljavabuild
> +  '';

Please target this at the staging branch, to make sure you get rid of most/all of the installPhase, see #344039.

Edit: Ah, that might not work, because you're using `maven.buildMavenPackage`. Hmm.. does `pljava` normally depend on `pg_config` to do any install stuff or why did you need to replace the whole installPhase?
