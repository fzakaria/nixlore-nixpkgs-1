From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-08-06
Date: Thu, 08 Aug 2024 11:35:21 +0000
Message-ID: <332764.c2275601875@nixpkgs.nixlore.dev>
In-Reply-To: <332764@nixpkgs.nixlore.dev>
References: <332764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332764#issuecomment-2275601875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

psqlodbc fails to build which is a dep of qtbase:

```
@nix {"action":"setPhase","phase":"buildPhase"}
build flags: SHELL=/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/bash
make  all-am
make[1]: Entering directory '/build/psqlodbc-10.01.0000'
/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.   -I/nix/store/0hbam1jm78njnky9
nyk3z2gjmvvabajz-unixODBC-2.3.12/include -I/nix/store/1l4ybz2g8mz31m5pg1y7s1qq0kd9i1n5-postgresql-16.3/include -I/nix/store/1l4ybz2g8mz31m5pg1y7s1qq0kd9i1n5-
postgresql-16.3/include/internal -DUNICODE_SUPPORT  -g -O2 -Wall -c -o psqlodbcw_la-info.lo `test -f 'info.c' || echo './'`info.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I/nix/store/0hbam1jm78njnky9nyk3z2gjmvvabajz-unixODBC-2.3.12/include -I/nix/store/1l4ybz2g8mz31m5pg1y7s1qq0kd9i1n
5-postgresql-16.3/include -I/nix/store/1l4ybz2g8mz31m5pg1y7s1qq0kd9i1n5-postgresql-16.3/include/internal -DUNICODE_SUPPORT -g -O2 -Wall -c info.c  -fPIC -DPI
C -o .libs/psqlodbcw_la-info.o
In file included from connection.h:14,
                 from info.c:34:
/nix/store/1l4ybz2g8mz31m5pg1y7s1qq0kd9i1n5-postgresql-16.3/include/internal/pqexpbuffer.h:168:8: error: unknown type name 'bool'
  168 | extern bool appendPQExpBufferVA(PQExpBuffer str, const char *fmt, va_list args) pg_attribute_printf(2, 0);
      |        ^~~~
make[1]: *** [Makefile:661: psqlodbcw_la-info.lo] Error 1
make[1]: Leaving directory '/build/psqlodbc-10.01.0000'
make: *** [Makefile:479: all] Error 2
```
