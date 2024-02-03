From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: procmail
Date: Sat, 03 Feb 2024 22:23:48 +0000
Message-ID: <286169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286169
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `procmail` on macOS

### Build log

```
$ nix log /nix/store/r4gpdy9wipms02bk0y2swlmgybjjy8zh-procmail-3.24.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/r4gpdy9wipms02bk0y2swlmgybjjy8zh-procmail-3.24.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/grx01vhhkk5bpmdw7c646d0xq6x5m3a4-v3.24.tar.gz
source root is procmail-3.24
setting SOURCE_DATE_EPOCH to timestamp 1646214776 of file procmail-3.24/src/variables.h
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
build flags: SHELL=/nix/store/5dbzggaw2194zb986zg9yzyjl14kxjra-bash-5.2-p21/bin/bash
/bin/sh ./initmake /bin/sh "/nix/store/5dbzggaw2194zb986zg9yzyjl14kxjra-bash-5.2-p21/bin/bash" "rm -f" "mv -f" "ln" \
 "-lm -ldir -lx -lsocket -lnet -linet -lnsl_s -lnsl_i -lnsl -lsun -lgen -lsockdns -ldl" \
 "/lib /usr/lib /usr/local/lib" \
 /dev/null "make" o \
 "clang" "-O  " "-s -lm " "procmail lockfile formail mailstat" \
 "procmail formail lockfile mailstat" \
 "procmailrc procmailsc procmailex" "src man" \
 "/nix/store/cx0xcp43nfi3kfrjvhaiya861qi0j2r0-procmail-3.24/bin" \
 "strip"
Whoeaaa!  There's something fishy going on here.
You have a look and see if you detect anything uncanny:
*******************************************************
clang -O _autotst.c -o _autotst -lm
_autotst.c:1:1: error: type specifier missing, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
main()
^
int
1 error generated.
::::
cc -O _autotst.c -o _autotst -lm
_autotst.c:1:1: error: type specifier missing, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
main()
^
int
1 error generated.
::::
gcc -O _autotst.c -o _autotst -lm
./initmake: line 159: gcc: command not found
::::
*******************************************************
I suggest you take a look at the definition of CFLAGS* and CC
in the Makefile before you try make again.
make: *** [Makefile:129: init] Error 1
```

### Additional context

I am guessing, based on the last-successful / first-failure info on Hydra (https://hydra.nixos.org/build/247686004), that this is probably fallout from the llvm 16 bump.

### Notify maintainers

@gebner @reckenrode 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286169
