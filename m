From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: always build with JIT enabled
Date: Fri, 21 Mar 2025 21:50:15 +0000
Message-ID: <391950.c2744518355@nixpkgs.nixlore.dev>
In-Reply-To: <391950@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950#issuecomment-2744518355
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, at least two reverse dependencies fail with something like this:

```
       > make[2]: Entering directory '/build/source/src/bin/pgcopydb'
       > echo "#define GIT_VERSION \""0.15"\"" > git-version.h
       > clang -std=c99 -D_GNU_SOURCE -g -I /nix/store/gp6i5l3vvsmy9vcv7v8vsg4c4sn5p83s-postgresql-17.4-dev/include -I /nix/store/gp6i5l3vvsmy9vcv7v8vsg4c4sn5p83s-postgresql-17.4-dev/include/server -I /nix/store/gp6i5l3vvsmy9vcv7v8vsg4c4sn5p83s-postgresql-17.4-dev/include/internal -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wcast-function-type -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -Wformat -Wall -Werror=implicit-int -Werror=implicit-function-declaration -Werror=return-type -Wno-declaration-after-statement -D_WANT_SEMUN -Wno-missing-braces -I/build/source/src/bin/pgcopydb/../lib/pg -I/build/source/src/bin/pgcopydb/../lib/log/src/ -I/build/source/src/bin/pgcopydb/../lib/subcommands.c/ -I/build/source/src/bin/pgcopydb/../lib/libs/ -I/build/source/src/bin/pgcopydb/../lib/parson/ -I/build/source/src/bin/pgcopydb/../lib/uthash/ -I/build/source/src/bin/pgcopydb/../lib/jenkins/  -c -MMD -MP -MF/build/source/src/bin/pgcopydb//.deps/blobs.Po -o blobs.o blobs.c
       > /nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash: line 1: clang: command not found
       > make[2]: *** [Makefile:90: blobs.o] Error 127
       > make[2]: Leaving directory '/build/source/src/bin/pgcopydb'
       > make[1]: *** [Makefile:7: pgcopydb] Error 2
       > make[1]: Leaving directory '/build/source/src/bin'
       > make: *** [Makefile:12: bin] Error 2
       For full logs, run:
         nix log /nix/store/kpzbb18h3p146gpgna9gxz1f6957nqzv-pgcopydb-0.15.drv
```

Will need to investigate whether that's caused by this PR, but I assume it is. It could be that those packages are using `pg_config` to decide which compiler to call...
