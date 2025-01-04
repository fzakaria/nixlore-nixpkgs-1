From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: improve fake pg_config in default output
Date: Sat, 04 Jan 2025 17:11:47 +0000
Message-ID: <341421.c2571358645@nixpkgs.nixlore.dev>
In-Reply-To: <341421@nixpkgs.nixlore.dev>
References: <341421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341421#issuecomment-2571358645
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther

Looks like this broke  https://www.postgresql.org/docs/current/view-pg-config.html

Previously 

```
> SELECT * FROM pg_catalog.pg_config();

       name        |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           setting                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           
-------------------+-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
 BINDIR            | /nix/store/78bpc8kg6f9pn256cjmfnpqhjghq31g3-devshell-dir/bin
 DOCDIR            | /nix/store/78bpc8kg6f9pn256cjmfnpqhjghq31g3-devshell-dir/share/doc/postgresql
 HTMLDIR           | /nix/store/78bpc8kg6f9pn256cjmfnpqhjghq31g3-devshell-dir/share/doc/postgresql
 INCLUDEDIR        | /nix/store/78bpc8kg6f9pn256cjmfnpqhjghq31g3-devshell-dir/include
 PKGINCLUDEDIR     | /nix/store/78bpc8kg6f9pn256cjmfnpqhjghq31g3-devshell-dir/include
 INCLUDEDIR-SERVER | /nix/store/78bpc8kg6f9pn256cjmfnpqhjghq31g3-devshell-dir/include/server
 LIBDIR            | /nix/store/c3xkibcraisd2yrs7h9wa1skg4d2h4w4-postgresql-and-plugins-15.7/lib
 PKGLIBDIR         | /nix/store/c3xkibcraisd2yrs7h9wa1skg4d2h4w4-postgresql-and-plugins-15.7/lib
 LOCALEDIR         | /nix/store/78bpc8kg6f9pn256cjmfnpqhjghq31g3-devshell-dir/share/locale
 MANDIR            | /nix/store/78bpc8kg6f9pn256cjmfnpqhjghq31g3-devshell-dir/share/man
 SHAREDIR          | /nix/store/78bpc8kg6f9pn256cjmfnpqhjghq31g3-devshell-dir/share/postgresql
 SYSCONFDIR        | /etc/postgresql
 PGXS              | /nix/store/j063gkab0kj312p0r5wlwh8hhs3ivmmv-postgresql-15.7/lib/pgxs/src/makefiles/pgxs.mk
 CONFIGURE         |  '--prefix=/nix/store/j063gkab0kj312p0r5wlwh8hhs3ivmmv-postgresql-15.7' '--with-openssl' '--with-libxml' '--with-icu' '--sysconfdir=/etc' '--libdir=$(lib)/lib' '--with-system-tzdata=/nix/store/2fnwcp6cbiy32lygrx8sild1bjp319mc-tzdata-2024a/share/zoneinfo' '--enable-debug' '--with-uuid=e2fs' '--with-lz4' '--with-zstd' '--with-gssapi' 'CC=clang' 'CXX=clang++' 'PKG_CONFIG=pkg-config' 'PKG_CONFIG_PATH=/nix/store/f2xa3kz4yi0dld22v26gx7szqqvcrh32-zlib-1.3.1-dev/lib/pkgconfig:/nix/store/1gxy0l4hwn10gs7nw5d1v7zrwza53n1v-readline-8.2p10-dev/lib/pkgconfig:/nix/store/wz4qh1bhlhh7gd96z616g1vnh9ig24j6-ncurses-6.4.20221231-dev/lib/pkgconfig:/nix/store/62089ajdd9nllw4shds5p0yv9awp2590-openssl-3.0.14-dev/lib/pkgconfig:/nix/store/dncqzb21a7yxpcigfjd0a8yfc4pdw6zw-libxml2-2.13.2-dev/lib/pkgconfig:/nix/store/6k4c7fcf41k5iwmi2s888n18ajrxyw5g-icu4c-74.2-dev/lib/pkgconfig:/nix/store/8b76kfsgv70b80yzyc5h4jfi2887zbzw-lz4-1.9.4-dev/lib/pkgconfig:/nix/store/8y01pxq2h5pxwpbrppwq0bwa8q5w7hzd-zstd-1.5.6-dev/lib/pkgconfig:/nix/store/kj8b87nki5rhf2429m87r9w8c7a1ag3s-libkrb5-1.21.3-dev/lib/pkgconfig'
 CC                | clang
 CPPFLAGS          | -I/nix/store/6k4c7fcf41k5iwmi2s888n18ajrxyw5g-icu4c-74.2-dev/include -I/nix/store/dncqzb21a7yxpcigfjd0a8yfc4pdw6zw-libxml2-2.13.2-dev/include/libxml2 -I/nix/store/8b76kfsgv70b80yzyc5h4jfi2887zbzw-lz4-1.9.4-dev/include -I/nix/store/8y01pxq2h5pxwpbrppwq0bwa8q5w7hzd-zstd-1.5.6-dev/include
 CFLAGS            | -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-deprecated-non-prototype -g -O2
 CFLAGS_SL         | 
 LDFLAGS           | -L/nix/store/5bim9dc64yzjb6b26mzajpbn79vbj9kw-libxml2-2.13.2/lib -L/nix/store/ydg0hf0aad42cxsb2wj2d6812i6s79v8-lz4-1.9.4-lib/lib -L/nix/store/vn0k5m0k3yi6aji8pbppqxxc7slr348y-zstd-1.5.6/lib -Wl,-dead_strip_dylibs
 LDFLAGS_EX        | 
 LDFLAGS_SL        | 
 LIBS              | -lpgcommon -lpgport -lzstd -llz4 -lxml2 -lssl -lcrypto -lgssapi_krb5 -lz -lreadline -lm 
 VERSION           | PostgreSQL 15.7
(23 rows)
```

Now 

```
> SELECT * FROM pg_catalog.pg_config();
 name | setting
------+---------
(0 rows)
```
