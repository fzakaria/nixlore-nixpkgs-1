From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: facetimehd
Date: Thu, 11 Jan 2024 16:00:41 +0000
Message-ID: <280306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280306
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *facetimehd-0.5.18-6.7*

### Build log
```console
In file included from /build/source/fthd_drv.h:24,
                 from /build/source/fthd_ddr.c:21:
/build/source/fthd_v4l2.h:17:10: fatal error: media/videobuf-dma-sg.h: No such file or directory
   17 | #include <media/videobuf-dma-sg.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[3]: *** [/nix/store/03jh5pmr4badl41jiarzmnqj7x3519nf-linux-6.7-dev/lib/modules/6.7.0/source/scripts/Makefile.build:243: /build/source/fthd_ddr.o] Error 1
make[2]: *** [/nix/store/03jh5pmr4badl41jiarzmnqj7x3519nf-linux-6.7-dev/lib/modules/6.7.0/source/Makefile:1911: /build/source] Error 2
make[1]: *** [/nix/store/03jh5pmr4badl41jiarzmnqj7x3519nf-linux-6.7-dev/lib/modules/6.7.0/source/Makefile:234: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/03jh5pmr4badl41jiarzmnqj7x3519nf-linux-6.7-dev/lib/modules/6.7.0/build'
make: *** [Makefile:12: all] Error 2
error: builder for '/nix/store/hx1fl92hr2y7whj03kr0qba1ch6knbnn-facetimehd-0.5.18-6.7.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/d7f15m7bwwjlgda10yaql71xxqxik5wl-kernel-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cnv0vbhq65ppplsk0hrlz216ya24ng5b-linux-6.7-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9w9vkf4ardr74ldzkp1cv7d19y6fw764-nixos-system-iMac-NixOS-Joao-24.05pre567746.317484b1ead8.drv' failed to build
```
### Additional context

*facetimehd* is being built as part of my system configuration by enabling the `hardware.facetimehd` option. `withCalibration` is also enabled but the build failure points specifically to *facetimehd* itself.

### Notify maintainers

@womfoo @grahamc @kraem

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 24.05 (Uakari), 24.05pre562218.6df37dc6a776`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280306
