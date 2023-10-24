From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.tsja: init at 0.5.0
Date: Tue, 24 Oct 2023 23:32:40 +0000
Message-ID: <262224.rc1370941185@nixpkgs.nixlore.dev>
In-Reply-To: <262224.patch.47646a34bae8@nixpkgs.nixlore.dev>
References: <262224@nixpkgs.nixlore.dev> <262224.patch.47646a34bae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262224#discussion_r1370941185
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

Could you make this file executable? I'm not sure why, but all other postgres packages i look at mark these executable.
