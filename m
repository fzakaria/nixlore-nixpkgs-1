From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cowsql
Date: Fri, 04 Jul 2025 15:10:58 +0000
Message-ID: <422442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422442
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

```sh
git checkout nixos-25.05
nix build .#cowsql
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: build of '/nix/store/f9nm2xazp1ah51sjjh3n5nffa7kdwzl9-cowsql-1.15.8.drv' on REDACTED_BUILD_HOST
failed: builder for '/nix/store/f9nm2xazp1ah51sjjh3n5nffa7kdwzl9-cowsql-1.15.8.drv' failed with exit code 2;
       last 25 log lines:
       >    40 | typedef double float_t;
       >       |                ^~~~~~~
       > In file included from /nix/store/05v1w86iss2qhfsfjldccibhsr3b0pvp-libuv-1.51.0-dev/include/uv.h:61,
       >                  from src/lib/transport.h:8,
       >                  from src/transport.c:1:
       > /nix/store/41pf3md9zgpda9kwh6rzn5kaddf7i0lp-glibc-2.40-66-dev/include/math.h:163:15: note: previous declaration of 'float_t' with type 'float_t' {aka 'float'}
       >   163 | typedef float float_t;
       >       |               ^~~~~~~
       > In file included from src/fsm.c:4:
       > src/lib/serialize.h:40:16: error: conflicting types for 'float_t'; have 'double'
       >    40 | typedef double float_t;
       >       |                ^~~~~~~
       > In file included from /nix/store/05v1w86iss2qhfsfjldccibhsr3b0pvp-libuv-1.51.0-dev/include/uv.h:61,
       >                  from src/lib/serialize.h:7:
       > /nix/store/41pf3md9zgpda9kwh6rzn5kaddf7i0lp-glibc-2.40-66-dev/include/math.h:163:15: note: previous declaration of 'float_t' with type 'float_t' {aka 'float'}
       >   163 | typedef float float_t;
       >       |               ^~~~~~~
       > make: *** [Makefile:1538: src/libcowsql_la-message.lo] Error 1
       > make: *** [Makefile:1587: src/libcowsql_la-roles.lo] Error 1
       > make: *** [Makefile:1615: src/libcowsql_la-transport.lo] Error 1
       > make: *** [Makefile:1447: src/libcowsql_la-conn.lo] Error 1
       > make: *** [Makefile:1433: src/client/libcowsql_la-protocol.lo] Error 1
       > make: *** [Makefile:1489: src/libcowsql_la-gateway.lo] Error 1
       > make: *** [Makefile:1482: src/libcowsql_la-fsm.lo] Error 1
       > make: *** [Makefile:1594: src/libcowsql_la-server.lo] Error 1
       For full logs, run:
         nix log /nix/store/f9nm2xazp1ah51sjjh3n5nffa7kdwzl9-cowsql-1.15.8.drv
error: builder for '/nix/store/f9nm2xazp1ah51sjjh3n5nffa7kdwzl9-cowsql-1.15.8.drv' failed with exit code 1;
       last 25 log lines:
       >    40 | typedef double float_t;
       >       |                ^~~~~~~
       > In file included from /nix/store/05v1w86iss2qhfsfjldccibhsr3b0pvp-libuv-1.51.0-dev/include/uv.h:61,
       >                  from src/lib/transport.h:8,
       >                  from src/transport.c:1:
       > /nix/store/41pf3md9zgpda9kwh6rzn5kaddf7i0lp-glibc-2.40-66-dev/include/math.h:163:15: note: previous declaration of 'float_t' with type 'float_t' {aka 'float'}
       >   163 | typedef float float_t;
       >       |               ^~~~~~~
       > In file included from src/fsm.c:4:
       > src/lib/serialize.h:40:16: error: conflicting types for 'float_t'; have 'double'
       >    40 | typedef double float_t;
       >       |                ^~~~~~~
       > In file included from /nix/store/05v1w86iss2qhfsfjldccibhsr3b0pvp-libuv-1.51.0-dev/include/uv.h:61,
       >                  from src/lib/serialize.h:7:
       > /nix/store/41pf3md9zgpda9kwh6rzn5kaddf7i0lp-glibc-2.40-66-dev/include/math.h:163:15: note: previous declaration of 'float_t' with type 'float_t' {aka 'float'}
       >   163 | typedef float float_t;
       >       |               ^~~~~~~
       > make: *** [Makefile:1538: src/libcowsql_la-message.lo] Error 1
       > make: *** [Makefile:1587: src/libcowsql_la-roles.lo] Error 1
       > make: *** [Makefile:1615: src/libcowsql_la-transport.lo] Error 1
       > make: *** [Makefile:1447: src/libcowsql_la-conn.lo] Error 1
       > make: *** [Makefile:1433: src/client/libcowsql_la-protocol.lo] Error 1
       > make: *** [Makefile:1489: src/libcowsql_la-gateway.lo] Error 1
       > make: *** [Makefile:1482: src/libcowsql_la-fsm.lo] Error 1
       > make: *** [Makefile:1594: src/libcowsql_la-server.lo] Error 1
       For full logs, run:
         nix log /nix/store/f9nm2xazp1ah51sjjh3n5nffa7kdwzl9-cowsql-1.15.8.drv
```

### Additional context

_No response_

### System metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.10, NixOS, 25.05 (Warbler), 25.05.20250606.70c74b0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/x1lsj3bnjq6n909mjsnr6maf632bg41m-source`

@aanderse @adamcstephens @jnsgruk @megheaiulian @mkg20001

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422442
