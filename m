From: "aisamu" <aisamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qrcode (on Darwin?)
Date: Fri, 01 Dec 2023 13:00:02 +0000
Message-ID: <271439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271439
X-GitHub-Login: aisamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build [qrcode](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/graphics/qrcode/default.nix) (tested only on Darwin)

(e.g. `nix build nixpkgs#qrcode`) 

### Build log

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/355z68sgpvs90ch76q2cvb5lk6cnblwj-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/x1xxsh1gp6y389hyl40a0i74dkxiprl7-bash-5.2-p15/bin/bash CC=cc
cc -Wall -Wextra -Werror -pedantic -ansi -std=c99 -O3 -c main.c -o main.o
cc -Wall -Wextra -Werror -pedantic -ansi -std=c99 -O3 -c pbm.c -o pbm.o
cc -Wall -Wextra -Werror -pedantic -ansi -std=c99 -O3 -c encoder.c -o encoder.o
cc -Wall -Wextra -Werror -pedantic -ansi -std=c99 -O3 -c decoder.c -o decoder.o
cc -Wall -Wextra -Werror -pedantic -ansi -std=c99 -O3 -c rs.c -o rs.o
rs.c:40:20: error: a function declaration without a prototype is deprecated in all versions of C [-Werror,-Wstrict-prototypes]
static void gf_init();
                   ^
                    void
rs.c:72:20: error: a function declaration without a prototype is deprecated in all versions of C [-Werror,-Wstrict-prototypes]
static void gf_init()
                   ^
                    void
2 errors generated.
make: *** [Makefile:10: rs.o] Error 1
```
### Additional context

The hints were useful and this short patch indeed did the trick:

```patch
--- a/rs.c
+++ b/rs.c
@@ -37,7 +37,7 @@
 // Galois Field operations
 //
 // init discrete logarithm lookup table
-static void gf_init();
+static void gf_init(void);
 // element-wise operations
 static byte gf_mul(byte x, byte y);
 static byte gf_div(byte x, byte y);
@@ -69,7 +69,7 @@
 	return a >= b ? a : b;
 }
 
-static void gf_init()
+static void gf_init(void)
 {
 	static char done = 0;
 	if (done) return;
``` 

### Notify maintainers

@7c6f434c

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.1.0, macOS 14.1.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

This looks like it hints at differences in compiler strictness across different OSs, so I'm opening this issue in case it's useful to fix a potential underlying issue!

Thanks for nixpkgs!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271439
