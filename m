From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.postgis: fix cross-compilation
Date: Fri, 18 Jul 2025 17:16:15 +0000
Message-ID: <424800.c3090140912@nixpkgs.nixlore.dev>
In-Reply-To: <424800@nixpkgs.nixlore.dev>
References: <424800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424800#issuecomment-3090140912
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: builder for '/nix/store/m24vv0aga6fqcvpam66wkv9153rsyb91-postgis-aarch64-unknown-linux-gnu-3.5.3.drv' failed with exit code 1;
>        last 25 log lines:
>        > checking for CUNIT... no
>        > configure: WARNING: could not locate CUnit required for unit tests
>        > checking for iconv.h... yes
>        > checking for libiconv_open in -liconv... no
>        > checking for iconv_open in -lc... yes
>        > checking for iconvctl... no
>        > checking for libiconvctl... no
>        > Using user-specified pg_config file: /nix/store/r1ln26jp7whqszz2jvfzrxj1r8gq4g1y-pg_config/bin/pg_config
>        > checking PostgreSQL version... PostgreSQL 17.5
>        > checking for libpq-fe.h... yes
>        > checking for PQserverVersion in -lpq... yes
>        > ------------------------------------------------------------------------
>        >   WARNING: You have set the --prefix to '/nix/store/7s4sxcxjzhb9hgkwdl8g69kcyhdjjkxj-postgis-aarch64-unknown-linux-gnu-3.5.3'. But we mostly
>        >   ignore the --prefix. For your info, using the values determined from
>        >   /nix/store/r1ln26jp7whqszz2jvfzrxj1r8gq4g1y-pg_config/bin/pg_config we will be installing:
>        >     * postgis shared library in /nix/store/gbalc300kv6dn7dpvanfh6yr31cqaikj-postgresql-aarch64-unknown-linux-gnu-17.5-lib/lib
>        >     * postgis SQL files in /nix/store/qw05cl957d0axvldjwl9fqa340i7fxxg-postgresql-aarch64-unknown-linux-gnu-17.5/share/postgresql/contrib/postgis-3.5
>        > ------------------------------------------------------------------------
>        > checking for xml2-config... /nix/store/j2gi38k4h3hr2mrqaqisv774p2kypyqm-libxml2-2.14.4-unstable-2025-06-20-dev/bin/xml2-config
>        > checking for libxml/tree.h... yes
>        > checking for libxml/parser.h... yes
>        > checking for libxml/xpath.h... yes
>        > checking for libxml/xpathInternals.h... yes
>        > checking for xmlInitParser in -lxml2... no
>        > configure: error: could not find libxml2
> ```

how did you build it? this should fix: nix build .#pkgsCross.riscv64.postgis
