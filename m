From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.postgis: enable tests
Date: Sat, 03 Aug 2024 09:35:33 +0000
Message-ID: <331876.rc1702654768@nixpkgs.nixlore.dev>
In-Reply-To: <331876.rc1702629609@nixpkgs.nixlore.dev>
References: <331876@nixpkgs.nixlore.dev> <331876.rc1702629609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331876#discussion_r1702654768
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
> @@ -58,7 +62,23 @@ stdenv.mkDerivation rec {
> [...]
> +      --replace-fail '$(REGRESS_INSTALLDIR)/share/contrib/postgis/*.sql' "$PWD/regress/00-regress-install$out/share/postgresql/contrib/postgis/*.sql"
> +    substituteInPlace doc/postgis-out.xml --replace-fail "http://www.oasis-open.org/docbook/xml/4.5/docbookx.dtd" "${docbook_xml_dtd_45}/xml/dtd/docbook/docbookx.dtd"
> +    initdb db_dir
> +    pg_ctl -D db_dir -o "-k /tmp" start
> +  '';
> +
> +  postCheck = ''
> +    pg_ctl -D db_dir stop

thanks for the link I was not aware of `postgresqlTestHook`

I will give it a try, as they do similar things in a more standard way
