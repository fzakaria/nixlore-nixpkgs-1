From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_net: 0.16.0 -> 0.18.0
Date: Sun, 06 Jul 2025 09:45:23 +0000
Message-ID: <422848.c3041256269@nixpkgs.nixlore.dev>
In-Reply-To: <422848@nixpkgs.nixlore.dev>
References: <422848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422848#issuecomment-3041256269
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422848`
Commit: `101c6df67b2dd214f797585fab07a83749ded36c`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- postgresql13Packages.pg_net
- postgresql14Packages.pg_net
- postgresql15Packages.pg_net
- postgresql16Packages.pg_net
- postgresqlPackages.pg_net (postgresql17Packages.pg_net)
- postgresql18Packages.pg_net

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- postgresql13Packages.pg_net
- postgresql14Packages.pg_net
- postgresql15Packages.pg_net
- postgresql16Packages.pg_net
- postgresqlPackages.pg_net (postgresql17Packages.pg_net)
- postgresql18Packages.pg_net

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- postgresql18Packages.pg_net

  :white_check_mark: 5 packages built:

- postgresql13Packages.pg_net
- postgresql14Packages.pg_net
- postgresql15Packages.pg_net
- postgresql16Packages.pg_net
- postgresqlPackages.pg_net (postgresql17Packages.pg_net)

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- postgresql18Packages.pg_net

  :white_check_mark: 5 packages built:

- postgresql13Packages.pg_net
- postgresql14Packages.pg_net
- postgresql15Packages.pg_net
- postgresql16Packages.pg_net
- postgresqlPackages.pg_net (postgresql17Packages.pg_net)

---

Error logs: `x86_64-darwin`

postgresql18Packages.pg_net
<pre>  164 |         ereport_domain(elevel, TEXTDOMAIN, __VA_ARGS__)
      |                                            ^~~~~~~~~~~
/nix/store/4a5xdp3hlskxkd8p02nyqxzmg08xnxdk-postgresql-18beta1-dev/include/server/utils/elog.h:147:4: note: expanded from macro 'ereport_domain'
  147 |                         __VA_ARGS__, errfinish(__FILE__, __LINE__, __func__); \
      |                         ^~~~~~~~~~~
src/worker.c:184:47: error: format specifies type 'size_t' (aka 'unsigned long') but the argument has type 'uint64' (aka 'unsigned long long') [-Werror,-Wformat]
  184 |     elog(DEBUG1, "Consumed %zu request rows", requests_consumed);
      |                            ~~~                ^~~~~~~~~~~~~~~~~
      |                            %llu
/nix/store/4a5xdp3hlskxkd8p02nyqxzmg08xnxdk-postgresql-18beta1-dev/include/server/utils/elog.h:240:34: note: expanded from macro 'elog'
  240 |         ereport(elevel, errmsg_internal(__VA_ARGS__))
      |                                         ^~~~~~~~~~~
/nix/store/4a5xdp3hlskxkd8p02nyqxzmg08xnxdk-postgresql-18beta1-dev/include/server/utils/elog.h:164:37: note: expanded from macro 'ereport'
  164 |         ereport_domain(elevel, TEXTDOMAIN, __VA_ARGS__)
      |                                            ^~~~~~~~~~~
/nix/store/4a5xdp3hlskxkd8p02nyqxzmg08xnxdk-postgresql-18beta1-dev/include/server/utils/elog.h:147:4: note: expanded from macro 'ereport_domain'
  147 |                         __VA_ARGS__, errfinish(__FILE__, __LINE__, __func__); \
      |                         ^~~~~~~~~~~
1 warning and 2 errors generated.
make: *** [<builtin>: src/worker.o] Error 1</pre>

---

Error logs: `aarch64-darwin`

postgresql18Packages.pg_net
<pre>  164 |         ereport_domain(elevel, TEXTDOMAIN, __VA_ARGS__)
      |                                            ^~~~~~~~~~~
/nix/store/lyq7lg8jb1z0k5qjkwvb1lqzbqz670w7-postgresql-18beta1-dev/include/server/utils/elog.h:147:4: note: expanded from macro 'ereport_domain'
  147 |                         __VA_ARGS__, errfinish(__FILE__, __LINE__, __func__); \
      |                         ^~~~~~~~~~~
src/worker.c:184:47: error: format specifies type 'size_t' (aka 'unsigned long') but the argument has type 'uint64' (aka 'unsigned long long') [-Werror,-Wformat]
  184 |     elog(DEBUG1, "Consumed %zu request rows", requests_consumed);
      |                            ~~~                ^~~~~~~~~~~~~~~~~
      |                            %llu
/nix/store/lyq7lg8jb1z0k5qjkwvb1lqzbqz670w7-postgresql-18beta1-dev/include/server/utils/elog.h:240:34: note: expanded from macro 'elog'
  240 |         ereport(elevel, errmsg_internal(__VA_ARGS__))
      |                                         ^~~~~~~~~~~
/nix/store/lyq7lg8jb1z0k5qjkwvb1lqzbqz670w7-postgresql-18beta1-dev/include/server/utils/elog.h:164:37: note: expanded from macro 'ereport'
  164 |         ereport_domain(elevel, TEXTDOMAIN, __VA_ARGS__)
      |                                            ^~~~~~~~~~~
/nix/store/lyq7lg8jb1z0k5qjkwvb1lqzbqz670w7-postgresql-18beta1-dev/include/server/utils/elog.h:147:4: note: expanded from macro 'ereport_domain'
  147 |                         __VA_ARGS__, errfinish(__FILE__, __LINE__, __func__); \
      |                         ^~~~~~~~~~~
1 warning and 2 errors generated.
make: *** [<builtin>: src/worker.o] Error 1</pre>
