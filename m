From: "TheRobo-13" <TheRobo-13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: OBS Vertical Canvas Plugin
Date: Fri, 15 Nov 2024 11:58:24 +0000
Message-ID: <356156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356156
X-GitHub-Login: TheRobo-13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build the plugin [obs-studio-plugins.obs-vertical-canvas](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=obs+vertical)

## Build log

Build Log
```building the system configuration...
error: builder for '/nix/store/4vzwvfx1x59kvlbqwka0y1wsqw89w5jr-obs-vertical-canvas-1.4.9.drv' failed with exit code 2;
       last 25 log lines:
       >   950 |         connect(linkedButton, &QCheckBox::stateChanged, [this] {
       >       |                                           ^~~~~~~~~~~~
       > In file included from /nix/store/065ljrg531nwq9idrmnnh0hc8rn217xf-qtbase-6.8.0/include/QtWidgets/QCheckBox:1,
       >                  from /build/source/config-dialog.hpp:3,
       >                  from /build/source/vertical-canvas.hpp:18,
       >                  from /build/source/vertical-canvas.cpp:1:
       > /nix/store/065ljrg531nwq9idrmnnh0hc8rn217xf-qtbase-6.8.0/include/QtWidgets/qcheckbox.h:41:10: note: declared here
       >    41 |     void stateChanged(int);
       >       |          ^~~~~~~~~~~~
       > /build/source/vertical-canvas.cpp: In constructor 'CanvasDock::CanvasDock(obs_data_t*, QWidget*)':
       > /build/source/vertical-canvas.cpp:1381:43: error: 'void QCheckBox::stateChanged(int)' is deprecated: Use checkStateChanged(
) instead [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
       >  1381 |         connect(replayEnable, &QCheckBox::stateChanged, [this] {
       >       |                                           ^~~~~~~~~~~~
       > /nix/store/065ljrg531nwq9idrmnnh0hc8rn217xf-qtbase-6.8.0/include/QtWidgets/qcheckbox.h:41:10: note: declared here
       >    41 |     void stateChanged(int);
       >       |          ^~~~~~~~~~~~
       > [ 36%] Building CXX object CMakeFiles/vertical-canvas.dir/source-tree.cpp.o
       > [ 42%] Building CXX object CMakeFiles/vertical-canvas.dir/transitions-dock.cpp.o
       > cc1plus: all warnings being treated as errors
       > make[2]: *** [CMakeFiles/vertical-canvas.dir/build.make:127: CMakeFiles/vertical-canvas.dir/scenes-dock.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > cc1plus: all warnings being treated as errors
       > make[2]: *** [CMakeFiles/vertical-canvas.dir/build.make:113: CMakeFiles/vertical-canvas.dir/vertical-canvas.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:86: CMakeFiles/vertical-canvas.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/4vzwvfx1x59kvlbqwka0y1wsqw89w5jr-obs-vertical-canvas-1.4.9.drv'.
error: 1 dependencies of derivation '/nix/store/a6ji09n8krgf2l76px7s2nhrb12mzrgr-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/abrqxzij2zk2246s68jzx5jwa0pzgjz9-nixos-system-laptop-24.11.20241111.dc460ec.drv' failed to build
```
## Additional context

the background removal plugin worked fine, so it seems like it's specifically this one with an issue

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.11 (Vicuna), 24.11.20241111.dc460ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/4r8s42c9mwfvgdlxv0izb1cmlzrsb5nz-source`

## Notify maintainers

@flexiondotorg

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356156
