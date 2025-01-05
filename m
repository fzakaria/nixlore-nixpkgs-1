From: "dvalnn" <dvalnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: unclutter
Date: Sun, 05 Jan 2025 15:27:23 +0000
Message-ID: <371153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371153
X-GitHub-Login: dvalnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build unclutter

## Build log

Build Log
```
Running phase: unpackPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/zidhf3k80g2d5i0nkgw6ybq6g74gx9d5-unclutter-8.tar.gz
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/zidhf3k80g2d5i0nkgw6ybq6g74gx9d5-unclutter-8.tar.gz
source root is unclutter
setting SOURCE_DATE_EPOCH to timestamp 766078849 of file unclutter/patchlevel.h
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash CC=cc
cc -O   -I/usr/include         -c -o unclutter.o unclutter.c
In file included from unclutter.c:27:
vroot.h: In function 'VirtualRootWindow':
vroot.h:41:1: error: type of 'screen' defaults to 'int' [-Wimplicit-int]
   41 | VirtualRootWindow(dpy, screen)
      | ^~~~~~~~~~~~~~~~~
unclutter.c: At top level:
unclutter.c:30:1: error: return type defaults to 'int' [-Wimplicit-int]
   30 | pexit(str)char *str;{
      | ^~~~~
unclutter.c: In function 'pexit':
unclutter.c:32:5: error: implicit declaration of function 'exit' [-Wimplicit-function-declaration]
   32 |     exit(1);
      |     ^~~~
unclutter.c:28:1: note: include '<stdlib.h>' or provide a declaration of 'exit'
   27 | #include "vroot.h"
  +++ |+#include <stdlib.h>
   28 |
unclutter.c:32:5: warning: incompatible implicit declaration of built-in function 'exit' [-Wbuiltin-declaration-mismatch]
   32 |     exit(1);
      |     ^~~~
unclutter.c:32:5: note: include '<stdlib.h>' or provide a declaration of 'exit'
unclutter.c: At top level:
unclutter.c:34:1: error: return type defaults to 'int' [-Wimplicit-int]
   34 | usage(){
      | ^~~~~
unclutter.c:75:1: error: return type defaults to 'int' [-Wimplicit-int]
   75 | nameinlist(display,window)
      | ^~~~~~~~~~
unclutter.c:96:1: error: return type defaults to 'int' [-Wimplicit-int]
   96 | createnullcursor(display,root)
      | ^~~~~~~~~~~~~~~~
unclutter.c:120:1: error: return type defaults to 'int' [-Wimplicit-int]
  120 | main(argc,argv)char **argv;{
      | ^~~~
unclutter.c: In function 'main':
unclutter.c:120:1: error: type of 'argc' defaults to 'int' [-Wimplicit-int]
unclutter.c:136:24: error: implicit declaration of function 'atoi' [-Wimplicit-function-declaration]
  136 |             idletime = atoi(*argv);
      |                        ^~~~
unclutter.c:169:24: error: implicit declaration of function 'malloc' [-Wimplicit-function-declaration]
  169 |     cursor = (Cursor*) malloc(numscreens*sizeof(Cursor));
      |                        ^~~~~~
unclutter.c:169:24: note: include '<stdlib.h>' or provide a declaration of 'malloc'
unclutter.c:169:24: warning: incompatible implicit declaration of built-in function 'malloc' [-Wbuiltin-declaration-mismatch]
unclutter.c:169:24: note: include '<stdlib.h>' or provide a declaration of 'malloc'
unclutter.c:51:27: error: implicit declaration of function 'abs' [-Wimplicit-function-declaration]
   51 | #define ALMOSTEQUAL(a,b) (abs(a-b)<=jitter)
      |                           ^~~
unclutter.c:229:24: note: in expansion of macro 'ALMOSTEQUAL'
  229 |                      !(ALMOSTEQUAL(rootx,oldx) && ALMOSTEQUAL(rooty,oldy))){
      |                        ^~~~~~~~~~~
unclutter.c:51:27: note: include '<stdlib.h>' or provide a declaration of 'abs'
   51 | #define ALMOSTEQUAL(a,b) (abs(a-b)<=jitter)
      |                           ^~~
unclutter.c:229:24: note: in expansion of macro 'ALMOSTEQUAL'
  229 |                      !(ALMOSTEQUAL(rootx,oldx) && ALMOSTEQUAL(rooty,oldy))){
      |                        ^~~~~~~~~~~
make: *** [<builtin>: unclutter.o] Error 1
```
## Additional context

Failing as part of NixOS-rebuild switch on my system.
Persistent problem for about a week now.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`

## Notify maintainers

@domenkozar

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371153
