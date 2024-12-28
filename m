From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tome4
Date: Sat, 28 Dec 2024 18:52:35 +0000
Message-ID: <368887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368887
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `tome4`

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/1cjwkjbbs1wbrpdj1n2bmi19dkfkrim6-t-engine4-src-1.7.6.tar.bz2
source root is t-engine4-src-1.7.6
setting SOURCE_DATE_EPOCH to timestamp 1688047838 of file t-engine4-src-1.7.6/game/modules/tome-1.7.6-gfx.team
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configure flags: gmake
Building configurations...
Running action 'gmake'...
Generating Makefile...
Generating build/TEngine.make...
Generating build/physfs.make...
Generating build/minilua.make...
Generating build/buildvm.make...
Generating build/luajit2.make...
Generating build/luasocket.make...
Generating build/fov.make...
Generating build/lpeg.make...
Generating build/luaprofiler.make...
Generating build/tcodimport.make...
Generating build/expatstatic.make...
Generating build/lxp.make...
Generating build/luamd5.make...
Generating build/luazlib.make...
Generating build/luabitop.make...
Generating build/te4-bzip.make...
Generating build/te4-wfc.make...
Generating build/utf8proc.make...
Done.
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash config=release
==== Building physfs (release) ====
Creating ../bin/Release
Creating ../obj/Release/physfs
physfsrwops.c
physfs_byteorder.c
physfs_unicode.c
physfs.c
../src/physfs/physfs.c:76:5: error: initialization of 'const PHYSFS_ArchiveInfo *' from incompatible pointer type 'const PHYSFS_Archiver *' [-Wincompati>
   76 |     &__PHYSFS_Archiver_BIND_PHYSFS,
      |     ^
../src/physfs/physfs.c:76:5: note: (near initialization for 'supported_types[0]')
make[1]: *** [physfs.make:165: ../obj/Release/physfs/physfs.o] Error 1
make: *** [Makefile:21: physfs] Error 2
```
## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.6, NixOS, 25.05 (Warbler), 25.05.20241227.634fd46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager-23.05.tar.gz, nixos, sops-nix"`
 - channels(x): `""`
 - nixpkgs: `/nix/store/zgzjib5vbxl9l2ridhjfvs1ll6lil8s6-source`
 -
## Notify maintainers

@peterhoeg

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368887
