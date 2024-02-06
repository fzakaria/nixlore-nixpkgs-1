From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: crda "Database signature verification failed. Invalid or empty regulatory file, note: a binary regulatory file should be used"
Date: Tue, 06 Feb 2024 09:49:16 +0000
Message-ID: <286715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286715
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix-build -A crda (on nixos-unstable, same on master)

### Build log
```
log here if short otherwise a link to a gist
warning: Ignoring setting 'impure-env' because experimental feature 'configurable-impure-env' is not enabled
note: keeping build directory '/tmp/nix-build-crda-4.14.drv-0'
error: builder for '/nix/store/9v361aghllk555s3g508pd3i2m9gzr22-crda-4.14.drv' failed with exit code 2;
       last 37 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/0xavp3ccpz3h7plvdrxb88xr9cq2hbdw-crda-4.14.tar.gz
       > source root is crda-4.14
       > setting SOURCE_DATE_EPOCH to timestamp 1515178391 of file crda-4.14/utils/key2pub.py
       > Running phase: patchPhase
       > applying patch /nix/store/d3g93ir4yf1kckcjq3viy5y7nn7rlisp-crda-4.14-python-3.patch
       > (Stripping trailing CRs from patch; use --binary to disable.)
       > patching file utils/key2pub.py
       > applying patch /nix/store/a8xpkl3d791y3sixqcn5bn0y3ymvm9dd-0001-Makefile-Link-libreg.so-against-the-crypto-library.patch
       > patching file Makefile
       > patching script interpreter paths in utils/
       > utils/key2pub.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/w4fvvhkzb0ssv0fw5j34pw09f0qw84w8-python3-3.11.7/bin/python"
       > substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'Makefile')
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: -j8 SHELL=/nix/store/cjbyb45nxiqidj95c4k1mh65azn1x896-bash-5.2-p21/bin/bash PREFIX=\$\(out\) SBINDIR=\$\(out\)/bin/ UDEV_RULE_DIR=\$\(out\)/lib/udev/rules.d/ REG_BIN=/nix/store/qx9xcsda4ypxfkg1x3s3ra1v6p38k6a5-wireless-regdb-2024.01.23/lib/crda/regulatory.bin all_noverify
       >   GEN  keys-gcrypt.c
       >   Trusted pubkeys: pubkeys/linville.key.pub.pem pubkeys/sforshee.key.pub.pem
       >   CC   libreg.so
       >   CC   crda.o
       >   CC   intersect.o
       >   CC   regdbdump.o
       >   CC   db2rd.o
       >   CC   optimize.o
       >   LD   intersect
       >   LD   regdbdump
       >   LD   db2rd
       >   LD   optimize
       >   LD   crda
       > Running phase: checkPhase
       > check flags: -j8 SHELL=/nix/store/cjbyb45nxiqidj95c4k1mh65azn1x896-bash-5.2-p21/bin/bash PREFIX=\$\(out\) SBINDIR=\$\(out\)/bin/ UDEV_RULE_DIR=\$\(out\)/lib/udev/rules.d/ REG_BIN=/nix/store/qx9xcsda4ypxfkg1x3s3ra1v6p38k6a5-wireless-regdb-2024.01.23/lib/crda/regulatory.bin VERBOSE=y verify
       >   CHK  /nix/store/qx9xcsda4ypxfkg1x3s3ra1v6p38k6a5-wireless-regdb-2024.01.23/lib/crda/regulatory.bin
       > Database signature verification failed.
       > Invalid or empty regulatory file, note: a binary regulatory file should be used.

```
### Additional context

Looking at git blame, there doesn't seem to be any recent change to crda so the failure is a side effect of some other commit

### Notify maintainers

doesn't seem to be any

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 faf912b086576fd1a15fca610166c98d47bc667e 
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286715
