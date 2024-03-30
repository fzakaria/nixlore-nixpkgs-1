From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: debBuild doesn't work with debian11x86_64
Date: Sat, 30 Mar 2024 13:31:00 +0000
Message-ID: <300238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300238
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It looks like `releaseTools.debBuild` doesn't work with `debian11x86_64` any more, due to what appears to be an incompatible glibc.

It seems to still work for `debian12x86_64`.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Try to build:
```nix
let
  pkgs = (import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/0ef56bec7281e2372338f2dfe7c13327ce96f6bb.tar.gz")) {}; # 2024-01-01
in pkgs.releaseTools.debBuild {
  diskImage = pkgs.vmTools.diskImageFuns.debian11x86_64 {};
  diskImageFormat = "qcow2";
  src       = pkgs.ncurses.src;
  name      = "ncurses-deb";
  buildInputs = [];
  meta.description = "No descr";
}
```

Note: `NIXPKGS_ALLOW_INSECURE=1` must be used for `checkinstall`.

### Expected behavior
Should succeed, probably.

### Screenshots
Fails with:
```
Running phase: installPhase

checkinstall 1.6.2, Copyright 2009 Felipe Eduardo Sanchez Diaz Duran
           This software is released under the GNU GPL.

The checkinstallrc file was not found at:
/nix/store/a99al93d45kkcpwvrpj2m4skbj0rj1bc-checkinstall-1.6.2/sbin/../checkinstallrc

Assuming default values.


*****************************************
**** Debian package creation selected ***
*****************************************

This package will be built according to these values: 

0 -  Maintainer: [ root@(none) ]
1 -  Summary: [ Package created with checkinstall 1.6.2 ]
2 -  Name:    [ ncurses ]
3 -  Version: [ 0.0.0 ]
4 -  Release: [ 1 ]
5 -  License: [ GPL ]
6 -  Group:   [ checkinstall ]
7 -  Architecture: [ amd64 ]
8 -  Source location: [ ncurses-6.4 ]
9 -  Alternate source location: [  ]
10 - Requires: [  ]
11 - Provides: [ ncurses ]
12 - Conflicts: [  ]
13 - Replaces: [  ]

Enter a number to change any of them or press ENTER to continue: 

Installing with /bin/sh -c make install...

========================= Installation results ===========================
/bin/sh: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/a99al93d45kkcpwvrpj2m4skbj0rj1bc-checkinstall-1.6.2/lib/installwatch.so)

****  Installation failed. Aborting package creation.

Cleaning up...OK

Bye.

[   45.476382] reboot: Power down
```

### Additional context
Test expression based on https://wiki.nixos.org/wiki/Nixpkgs/Building_RPM_DEB_with_nixpkgs

### Notify maintainers
Not sure if anyone is maintaining this but the last people to touch this file were @tdemin @ztzg @abbradar

### Metadata
I don't think it's relevant.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300238
