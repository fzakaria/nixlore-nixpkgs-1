From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpg_query: 16-5.1.0 -> 17-6.0.0
Date: Thu, 12 Dec 2024 21:50:38 +0000
Message-ID: <352771.c2540082320@nixpkgs.nixlore.dev>
In-Reply-To: <352771@nixpkgs.nixlore.dev>
References: <352771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352771#issuecomment-2540082320
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libpq_query on x86_64-darwin fails with a similar error to #361982

```
       > In file included from src/pg_query_json_plpgsql.c:2:
       > In file included from src/pg_query_json_plpgsql.h:5:
       > In file included from ./src/postgres/include/plpgsql.h:21:
       > In file included from ./src/postgres/include/commands/trigger.h:16:
       > In file included from ./src/postgres/include/access/tableam.h:24:
       > In file included from ./src/postgres/include/storage/read_stream.h:17:
       > In file included from ./src/postgres/include/storage/bufmgr.h:17:
       > ./src/postgres/include/port/pg_iovec.h:54:10: error: call to undeclared function 'preadv'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
       >                 return preadv(fd, iov, iovcnt, offset);
       >                        ^
       > ./src/postgres/include/port/pg_iovec.h:93:10: error: call to undeclared function 'pwritev'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
       >                 return pwritev(fd, iov, iovcnt, offset);
       >                        ^
       > 2 errors generated.
```
