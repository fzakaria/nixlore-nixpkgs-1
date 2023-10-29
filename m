From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: allow kea to cross-compile
Date: Sun, 29 Oct 2023 17:32:55 +0000
Message-ID: <263516.rc1375479297@nixpkgs.nixlore.dev>
In-Reply-To: <263516.patch.5628aeb5b08e@nixpkgs.nixlore.dev>
References: <263516@nixpkgs.nixlore.dev> <263516.patch.5628aeb5b08e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263516#discussion_r1375479297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/kea/default.nix b/pkgs/tools/networking/kea/default.nix
> @@ -48,9 +51,10 @@ stdenv.mkDerivation rec {
> [...]
>      "--localstatedir=/var"
>      "--with-openssl=${lib.getDev openssl}"
> -    "--with-mysql=${lib.getDev libmysqlclient}/bin/mysql_config"
> -    "--with-pgsql=${postgresql}/bin/pg_config"
> -  ];
> +  ]
> +  ++ (lib.optional withPostgres "--with-pgsql=${postgresql}/bin/pg_config")
> +  ++ (lib.optional withMysql "--with-mysql=${lib.getDev libmysqlclient}/bin/mysql_config");

```suggestion
  ++ lib.optional withPostgres "--with-pgsql=${postgresql}/bin/pg_config"
  ++ lib.optional withMysql "--with-mysql=${lib.getDev libmysqlclient}/bin/mysql_config";
```
