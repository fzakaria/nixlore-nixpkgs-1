From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.postgis: enable tests
Date: Sat, 03 Aug 2024 08:59:53 +0000
Message-ID: <331876.rc1702637325@nixpkgs.nixlore.dev>
In-Reply-To: <331876.rc1702629609@nixpkgs.nixlore.dev>
References: <331876@nixpkgs.nixlore.dev> <331876.rc1702629609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331876#discussion_r1702637325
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

unpinning postgres produces expected failure

```
2024-08-03 08:57:11.054 UTC [9345] ERROR:  could not load library "/build/postgis-3.4.2/regress/00-regress-install/nix/store/s8rilmq4irbivy6f5g6yvd21fc9bjw8c-postgis-3.4.2/lib/postgis_raster-3.so": /nix/store/gsa6jmsac2gqyfazlfncbj251q936wqi-libspatialite-5.1.0/lib/libspatialite.so.8: undefined symbol: xmlNanoHTTPCleanup, version LIBXML2_2.4.30
```
no postgres is running afterwards, I assume all sandbox processes ( cgroup??? ) gets cleaned 
```
ps aux | grep post
kirillvr   21385  0.0  0.0   6736  1536 pts/0    S+   18:58   0:00 grep post
```
