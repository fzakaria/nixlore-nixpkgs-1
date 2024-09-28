From: "starptr" <starptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.pystray on darwin
Date: Sat, 28 Sep 2024 10:39:48 +0000
Message-ID: <345068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345068
X-GitHub-Login: starptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Attempt to build on darwin with `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1`.

### Build log
```
/tmp/nix-build-libayatana-indicator-0.9.4.drv-0/source/src/indicator-desktop-shortcuts.c:28:10: fatal error: 'gio/gdesktopappinfo.h' file not found
#include <gio/gdesktopappinfo.h>
         ^~~~~~~~~~~~~~~~~~~~~~~
[ 65%] Building C object src/CMakeFiles/ayatana-indicator3.dir/indicator-ng.c.o
1 error generated.
make[2]: *** [src/CMakeFiles/ayatana-indicator3.dir/build.make:106: src/CMakeFiles/ayatana-indicator3.dir/indicator-desktop-shortcuts.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
checking for PTHREAD_PRIO_INHERIT... yes
checking for pthread_setname_np(const char*)... yes
make[1]: *** [CMakeFiles/Makefile2:161: src/CMakeFiles/ayatana-indicator3.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
checking for pthread_setname_np(pthread_t, const char*)... no
error: builder for '/nix/store/nl4dih07srahn67b5h3xa4xhial7g2s7-libayatana-indicator-0.9.4.drv' failed with exit code 2;
       last 10 log lines:
       > [ 60%] Building C object src/CMakeFiles/ayatana-indicator3.dir/indicator-object.c.o
       > /tmp/nix-build-libayatana-indicator-0.9.4.drv-0/source/src/indicator-desktop-shortcuts.c:28:10: fatal error: 'gio/gdesktopappinfo.h' file not found
       > #include <gio/gdesktopappinfo.h>
       >          ^~~~~~~~~~~~~~~~~~~~~~~
       > [ 65%] Building C object src/CMakeFiles/ayatana-indicator3.dir/indicator-ng.c.o
       > 1 error generated.
       > make[2]: *** [src/CMakeFiles/ayatana-indicator3.dir/build.make:106: src/CMakeFiles/ayatana-indicator3.dir/indicator-desktop-shortcuts.c.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:161: src/CMakeFiles/ayatana-indicator3.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/nl4dih07srahn67b5h3xa4xhial7g2s7-libayatana-indicator-0.9.4.drv'.
error: 1 dependencies of derivation '/nix/store/7a94d0bfg81hkfpdy41468cbwp252a7n-libayatana-appindicator-0.5.92.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cd9fwklk1yh1pknswkjrnc72msnbqmng-python3.11-pystray-0.19.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/557ap3b2klhim1qqwwqap8clax19x7rz-jellyfin-mpv-shim-2.6.0.drv' failed to build
```
### Additional context

It looks like it tries to build appindicator, one of the backends for pystray, by building libayatana. Currently, I guess the package explicitly doesn't support Darwin so this is expected, so this issue is for working on bringing it to darwin.

### Notify maintainers

I guess the current maintainer for the linux target is @jojosch, but not sure if this is considered in-scope, since this is for another target.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345068
