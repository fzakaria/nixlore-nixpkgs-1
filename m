From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cataclysmDDA.git.curses
Date: Fri, 01 Nov 2024 20:55:17 +0000
Message-ID: <352985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352985
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
`$ nix-shell -I channel:nixpkgs-unstable -p cataclysmDDA.git.curses`

### Build log

```
g++ -isystem src/third-party -DRELEASE -DBACKTRACE -DLOCALIZE -DPREFIX="/nix/store/wl3a885dxkg691733dldg9szg27vl2yz-cataclysm-dda-git-2022-08-20" -DDATA_DIR_PREFIX -DUSE_HOME_DIR -Os -Wodr -Werror -Wall -Wextra -Wformat-signedness -Wlogical-op -Wmissing-declarations -Wmissing-noreturn -Wnon-virtual-dtor -Wold-style-cast -Woverloaded-virtual -Wpedantic -Wsuggest-override -Wunused-macros -Wzero-as-null-pointer-constant -Wno-unknown-warning-option -Wno-dangling-reference -Wredundant-decls    -fsigned-char  -std=c++14 -D_DEFAULT_SOURCE -D_XOPEN_SOURCE=600 -I/nix/store/5fk6fyzbar5hmrhm5hnjdvvk261afms3-ncurses-6.4-dev/include -MMD -MP -Winvalid-pch -include pch/main-pch.hpp -c src/cata_utility.cpp -o obj/cata_utility.o
src/cata_utility.cpp:26:10: fatal error: zlib.h: No such file or directory
   26 | #include "zlib.h"
      |          ^~~~~~~~
compilation terminated.
make: *** [Makefile:954: obj/cata_utility.o] Error 1
make: *** Waiting for unfinished jobs....
error: builder for '/nix/store/3dp6q26p1cp3zvkiqlfkzzhm2vczp621-cataclysm-dda-git-2022-08-20.drv' failed with exit code 2;
```

### Additional context

Tiles version works fine. `cataclysmDDA.bn-git.curses` also builds.

### Notify maintainers

@mnacamura @DeeUnderscore @rardiol 

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.05 (Uakari), 24.05.6043.64b80bfb316b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352985
