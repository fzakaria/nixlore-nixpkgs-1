From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresqlPackages.pljava:init at version 1.6.7
Date: Thu, 07 Nov 2024 21:38:24 +0000
Message-ID: <353530.rc1833404119@nixpkgs.nixlore.dev>
In-Reply-To: <353530.rc1828214187@nixpkgs.nixlore.dev>
References: <353530@nixpkgs.nixlore.dev> <353530.rc1828214187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353530#discussion_r1833404119
X-GitHub-Login: Ma27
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

@wolfgangwalther hmm AFAIU this doesn't suffer from the `/nix/store/.../nix/store/...` issue the other plugins have, right?
