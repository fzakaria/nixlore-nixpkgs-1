From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.tsja: init at 0.5.0
Date: Wed, 25 Oct 2023 23:29:40 +0000
Message-ID: <262224.rc1372415569@nixpkgs.nixlore.dev>
In-Reply-To: <262224.rc1370941185@nixpkgs.nixlore.dev>
References: <262224@nixpkgs.nixlore.dev> <262224.rc1370941185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262224#discussion_r1372415569
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/tsja.nix b/pkgs/servers/sql/postgresql/ext/tsja.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  buildInputs = [ mecab postgresql ];
> +
> +  installPhase = ''
> +    mkdir -p $out/lib $out/share/postgresql/extension
> +    mv libtsja.so $out/lib
> +    mv dbinit_libtsja.txt $out/share/postgresql/extension/libtsja_dbinit.sql

Maybe not explicitly in the builders, but every package build I've inspected has executable `.sql` files. Try for example:

    fd '\.sql$' $(nix-build . -A postgresql14Packages.smlar --no-out-link) --type x

I've been search for why this might be the case, but I have not gotten any wiser. I don't consider this a blocker.
