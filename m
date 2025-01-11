From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rofi-file-browser: Fix build error & warnings
Date: Sat, 11 Jan 2025 07:57:53 +0000
Message-ID: <372856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372856
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix build error we've been having for a while:
```
error: builder for '/nix/store/9pc8vm8sy9lh6cj9yxppjplp0gjpsfl0-rofi-file-browser-extended-1.3.1.drv' failed with exit code 2;
       last 10 log lines:
       >    52 | gboolean      g_pattern_match          (GPatternSpec *pspec,
       >       |               ^~~~~~~~~~~~~~~
       > /build/source/src/filebrowser.c:380:27: error: initialization of 'cairo_surface_t * (*)(const Mode *, unsigned int,  unsigned int)' {aka 'struct _cairo_surface * (*
)(const struct rofi_mode *, unsigned int,  unsigned int)'} from incompatible pointer type 'cairo_surface_t * (*)(const Mode *, unsigned int,  int)' {aka 'struct _cairo_surfa
ce * (*)(const struct rofi_mode *, unsigned int,  int)'} [-Wincompatible-pointer-types]
       >   380 |     ._get_icon          = file_browser_get_icon,
       >       |                           ^~~~~~~~~~~~~~~~~~~~~
       > /build/source/src/filebrowser.c:380:27: note: (near initialization for 'mode._get_icon')
       > make[2]: *** [CMakeFiles/filebrowser.dir/build.make:90: CMakeFiles/filebrowser.dir/src/filebrowser.c.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:85: CMakeFiles/filebrowser.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/9pc8vm8sy9lh6cj9yxppjplp0gjpsfl0-rofi-file-browser-extended-1.3.1.drv'.
```
A patch was made to fix the build for gentoo (https://github.com/marvinkreis/rofi-file-browser-extended/commit/6f62a2d0784a6937d35ac8f6df2e22c23bbfc8f4) but no official patch was ever released.

I tested the change using:
```sh
nix build --impure --expr 'with import ./. {}; rofi.override { plugins = [ rofi-file-browser ]; }'
./result/bin/rofi -modi file-browser-extended -show file-browser-extended
```
I also added myself as maintainer since I'm the maintainer for rofi (even though I don't use it anymore 👀).

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/372856
base-commit: 6293940374db64e67cb816fa301f1d847e52b259
