From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.tsja: init at 0.5.0
Date: Wed, 25 Oct 2023 08:48:04 +0000
Message-ID: <262224.rc1371386359@nixpkgs.nixlore.dev>
In-Reply-To: <262224.rc1370941185@nixpkgs.nixlore.dev>
References: <262224@nixpkgs.nixlore.dev> <262224.rc1370941185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262224#discussion_r1371386359
X-GitHub-Login: chayleaf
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

that's not what I'm seeing? I see plenty of simple `cp *.sql $out/share/postgresql/extension`
