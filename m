From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.gsm
Date: Fri, 16 Aug 2024 03:47:49 +0000
Message-ID: <335015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335015
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *pkgsLLVM.gsm*

### Build log
```
~/Documents/nix-zed> nix build 'github:nixos/nixpkgs/master#pkgsLLVM.gsm'                                                     1 08/15/2024 08:32:47 PM
error: builder for '/nix/store/xb85qml9fs9xpc8i54syixflgis8j5ir-gsm-x86_64-unknown-linux-gnu-1.0.22.drv' failed with exit code 2;
       last 17 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/91sxkvgfpygky8b3hqp3cjha4mf3dqyp-gsm-1.0.22.tar.gz
       > source root is gsm-1.0-pl22
       > setting SOURCE_DATE_EPOCH to timestamp 1659638913 of file gsm-1.0-pl22/ChangeLog
       > Running phase: patchPhase
       > substituteStream() in derivation gsm-x86_64-unknown-linux-gnu-1.0.22: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'Makefile')
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/bash SHELL=/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/bash INSTALL_ROOT=\$\(out\) CC=clang
       > clang -c -O2 -DNeedFunctionPrototypes=1 -Wall -Wno-comment -DSASR     -DWAV49  -I./inc src/add.c
       > src/add.c:13:10: fatal error: 'stdio.h' file not found
       >    13 | #include        <stdio.h>
       >       |                 ^~~~~~~~~
       > 1 error generated.
       > make: *** [Makefile:277: src/add.o] Error 1
       For full logs, run 'nix log /nix/store/xb85qml9fs9xpc8i54syixflgis8j5ir-gsm-x86_64-unknown-linux-gnu-1.0.22.drv'.
```
### Additional context

I've temporarily worked around this issue by using ffmpeg_7-full and withGsm set to false.

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/335015
