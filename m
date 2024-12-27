From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: uasm
Date: Fri, 27 Dec 2024 20:06:54 +0000
Message-ID: <368633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368633
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build uasm from unstable (`github:nixos/nixpkgs/634fd46801442d760e09493a794c4f15db2d0cbb`).

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/w98ia5fj94bmi7zm17wq63cc3rya2hrh-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/96jj8d9f05shwww7nrzx60k4q4077p8s-fix-v2_55-compilation-on-macos.patch
patching file ClangOSX64.mak
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j3 SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash CC=cc
mkdir GccUnixR
cc -D __UNIX__ -c -IH -D __UNIX__ -DNDEBUG -O2 -funsigned-char -Wwrite-strings   -o GccUnixR/main.o main.c
cc -D __UNIX__ -c -IH -D __UNIX__ -DNDEBUG -O2 -funsigned-char -Wwrite-strings   -o GccUnixR/apiemu.o apiemu.c
cc -D __UNIX__ -c -IH -D __UNIX__ -DNDEBUG -O2 -funsigned-char -Wwrite-strings   -o GccUnixR/orgfixup.o orgfixup.c
cc -D __UNIX__ -c -IH -D __UNIX__ -DNDEBUG -O2 -funsigned-char -Wwrite-strings   -o GccUnixR/assemble.o assemble.c
main.c: In function 'main':
main.c:95:17: warning: assignment discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
   95 |         argv[0] = pEnv;
      |                 ^
cc -D __UNIX__ -c -IH -D __UNIX__ -DNDEBUG -O2 -funsigned-char -Wwrite-strings   -o GccUnixR/assume.o assume.c
cc -D __UNIX__ -c -IH -D __UNIX__ -DNDEBUG -O2 -funsigned-char -Wwrite-strings   -o GccUnixR/atofloat.o atofloat.c
assemble.c: In function 'PassOneChecks':
assemble.c:1042:32: warning: comparison between pointer and integer
 1042 |         if ( curr->sym.altname > 1 )
      |                                ^
assemble.c: In function 'OnePass':
assemble.c:1181:17: error: implicit declaration of function 'AddSimdTypes' [-Wimplicit-function-declaration]
 1181 |                 AddSimdTypes();
      |                 ^~~~~~~~~~~~
In file included from assemble.c:18:
assemble.c: In function 'get_module_name':
H/globals.h:51:17: error: implicit declaration of function 'strupr'; did you mean '_strupr'? [-Wimplicit-function-declaration]
   51 | #define _strupr strupr
      |                 ^~~~~~
assemble.c:1280:5: note: in expansion of macro '_strupr'
 1280 |     _strupr( ModuleInfo.name );
      |     ^~~~~~~
assemble.c: In function 'GetExt':
assemble.c:1430:23: warning: return discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
 1430 |                 return( EXE_EXT );
      |                       ^
assemble.c:1433:23: warning: return discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
 1433 |                 return( BIN_EXT );
      |                       ^
assemble.c:1435:15: warning: return discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
 1435 |         return( OBJ_EXT );
      |               ^
assemble.c:1437:15: warning: return discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
 1437 |         return( LST_EXT );
      |               ^
assemble.c:1439:15: warning: return discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
 1439 |         return( ERR_EXT );
      |               ^
In file included from assemble.c:94:
assemble.c: In function 'AssembleModule':
H/Colors.h:12:15: warning: format '%lu' expects argument of type 'long unsigned int', but argument 3 has type 'uint_32' {aka 'unsi>
   12 | #define KWHT  "\x1B[37m"
      |               ^~~~~~~~~~
H/Colors.h:20:17: note: in expansion of macro 'KWHT'
   20 | #define FWHT(x) KWHT x RST
      |                 ^~~~
assemble.c:1801:56: note: in expansion of macro 'FWHT'
 1801 |                                                 printf(FWHT("%s: %lu lines, "), GetFNamePart(GetFName(ModuleInfo.srcfile)->
      |                                                        ^~~~
make: *** [gccLinux64.mak:35: GccUnixR/assemble.o] Error 1
make: *** Waiting for unfinished jobs....
```
## Additional context

From what I can see, probably related to new gcc 14 default.
I set `nixpkgs.hostPlatform.gcc.{arch,tune}` to `"znver4"`, which may be relevant.

The package was being built as a dependency of `7zz`, because I had had `useUasm` enabled because the feature flag didn't work correctly before a recent commit.
I have since disabled it, and `7zz` builds fine, so this is no longer relevant to me, but still a failure that should probably be addressed.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5-xanmod1, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/alfarel/.config/nix/nix.conf:/nix/store/v5pkh7wda19iw13vsc4ma7cr8sbhzxs1-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/alfarel/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/alfarel/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/alfarel/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/3vdv3p0nhfzz4k3xv5dfmn6qw653xc2z-lix-2.91.1/share`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`

## Notify maintainers

@thiagokokada

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368633
