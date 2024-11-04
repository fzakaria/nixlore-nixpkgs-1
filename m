From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresqlPackages.pljava:init at version 1.6.7
Date: Mon, 04 Nov 2024 18:54:11 +0000
Message-ID: <353530.rc1828230420@nixpkgs.nixlore.dev>
In-Reply-To: <353530.patch.d16484c38660@nixpkgs.nixlore.dev>
References: <353530@nixpkgs.nixlore.dev> <353530.patch.d16484c38660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353530#discussion_r1828230420
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pljava.nix b/pkgs/servers/sql/postgresql/ext/pljava.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper maven openjdk postgresql openssl postgresql gcc libkrb5 pkg-config ];
> +
> +  buildInputs = [ stdenv.cc.cc.lib which];
> +
> +  buildPhase = ''
> +    export PATH=$(lib.makeBinPath [ postgresql ]):$PATH
> +  '';

Is overriding the whole buildPhase really intended? I don't know how `buildMavenPackage` works.. but I would expect this to be something like a preBuild hook?

Also if you need to add this to PATH - do you maybe need to add `postgresql` to `buildInputs` instead?
