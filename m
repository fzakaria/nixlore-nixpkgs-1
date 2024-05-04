From: "CrepeGoat" <CrepeGoat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `libdevil` on `x86_64-darwin`
Date: Sat, 04 May 2024 17:29:45 +0000
Message-ID: <309078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309078
X-GitHub-Login: CrepeGoat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-shell -p libdevil`

### Build log

full log - https://gist.github.com/CrepeGoat/39fcb16f0c03812d409768f9dcffcf3a
log excerpt:
```console
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I../include/IL -I ./../src-IL/include -I ./../include -fgnu89-inline -msse -msse2 -msse3 -I/nix/store/g51kbsic8hm1pqiyrznkdzl9wwjfsxcx-openexr-2.5.10-dev/include/OpenEXR -I/nix/store/g51kbsic8hm1pqiyrznkdzl9wwjfsxcx-openexr-2.5.10-dev/include -I/nix/store/g51kbsic8hm1pqiyrznkdzl9wwjfsxcx-openexr-2.5.10-dev/include/OpenEXR -g -O2 -c ./../src-IL/src/il_wbmp.c  -fno-common -DPIC -o .libs/libIL_la-il_wbmp.o
/nix/store/dcd018g56mxjpa6vq8hm0d7xvwbxsjqx-bash-5.2p26/bin/bash ../libtool --tag=CXX   --mode=compile clang++ -DHAVE_CONFIG_H -I. -I../include/IL  -I ./../src-IL/include -I ./../include  -I/nix/store/g51kbsic8hm1pqiyrznkdzl9wwjfsxcx-openexr-2.5.10-dev/include/OpenEXR -I/nix/store/g51kbsic8hm1pqiyrznkdzl9wwjfsxcx-openexr-2.5.10-dev/include -I/nix/store/g51kbsic8hm1pqiyrznkdzl9wwjfsxcx-openexr-2.5.10-dev/include/OpenEXR  -O3 -c -o libIL_la-il_squish.lo `test -f './../src-IL/src/il_squish.cpp' || echo './'`./../src-IL/src/il_squish.cpp
In file included from ./../src-IL/src/il_nvidia.cpp:16:
./../src-IL/include/il_manip.h:61:2: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
        register int s =  (i >> 16) & 0x00008000;
        ^~~~~~~~~
./../src-IL/include/il_manip.h:62:2: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
        register int e = ((i >> 23) & 0x000000ff) - (127 - 15);
        ^~~~~~~~~
./../src-IL/include/il_manip.h:63:2: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
        register int m =   i        & 0x007fffff;
        ^~~~~~~~~
3 errors generated.
make[1]: *** [Makefile:1372: libIL_la-il_nvidia.lo] Error 1
```
### Additional context

This is a dependency for `jellyfin` -> `nix-shell -p jellyfin` also fails for me atm.

### Notify maintainers

No maintainers listed for `libdevil` - https://github.com/NixOS/nixpkgs/blob/383ffe076d9b633a2e97b6e4dd97fc15fcf30159/pkgs/development/libraries/libdevil/default.nix#L75

Last users to edit this definition:
- @Ericson2314
- @SuperSandro2000

Maintainers for `jellyfin`, which is also affected by this:
- @nyanloutre
- @minijackson
- @purcell
- @jojosch

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(work): `"darwin"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309078
