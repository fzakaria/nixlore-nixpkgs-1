From: "IGJoshua" <IGJoshua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.mingwW64.buildPackages.libblocksruntime
Date: Mon, 02 Sep 2024 12:03:05 +0000
Message-ID: <338989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338989
X-GitHub-Login: IGJoshua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build pkgsCross.mingwW64.buildPackages.libblocksruntime

### Build log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/aas5bpzizy6j53c4bvfyf523xwk4g2h3-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
CC=clang
AR=ar
RANLIB=ranlib
CFLAGS=-O2
LIB=libBlocksRuntime.a
SRC=BlocksRuntime
if test -f $LIB; then rm $LIB; fi
"$CC" -c $CFLAGS -o $SRC/data.o $SRC/data.c \
&& "$CC" -c $CFLAGS -o $SRC/runtime.o -I . $SRC/runtime.c \
&& "$AR" cr $LIB $SRC/data.o $SRC/runtime.o \
&& "$RANLIB" $LIB
In file included from BlocksRuntime/runtime.c:25:
BlocksRuntime/Block_private.h:37:10: fatal error: 'stdbool.h' file not found
   37 | #include <stdbool.h>
      |          ^~~~~~~~~~~
1 error generated.
```
### Additional context

This may be a bit of an odd case, I don't know for certain whether or not this is considered a supported case for this package, it's been hard to find anything on it, except for some msys2 package definitions that seem to indicate it is.

### Notify maintainers

There's no maintainers, but @dtzWill and @markuskowa were the ones to make substantive changes most recently to the root package.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 23.11 (Tapir), 23.11.20240709.205fd42`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338989
