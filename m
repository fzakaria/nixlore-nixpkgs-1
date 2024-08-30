From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libreoffice: avoid qt&kde dev dependencies when build with kdeIntegration
Date: Fri, 30 Aug 2024 23:36:09 +0000
Message-ID: <338498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

nix store diff-closures with only this change:
```
at-spi2-core: -2.1 MiB
breeze-icons: -13.2 KiB
cups: -190.1 KiB
double-conversion: -107.1 KiB
extra-cmake-modules: 6.20.0 → ∅, -724.0 KiB
fix-qt-builtin-paths.sh: ε → ∅
fix-qt-module-paths.sh: ε → ∅
fribidi: -83.8 KiB
gmp-with-cxx: -211.3 KiB
graphite2: -46.4 KiB
gst-plugins-bad: -3.1 MiB
gst-plugins-base: -6.0 MiB
gstreamer: -6.1 MiB
gtk+3: -17.2 MiB
harfbuzz: -1.9 MiB
karchive: -76.5 KiB
kbookmarks: -62.1 KiB
kcodecs: -63.1 KiB
kcolorscheme: -49.4 KiB
kcompletion: -103.1 KiB
kconfig: -260.3 KiB
kcoreaddons: -356.5 KiB
kcrash: -21.9 KiB
kdbusaddons: -34.1 KiB
kdoctools: -34.6 KiB
kguiaddons: -88.4 KiB
ki18n: -223.4 KiB
kiconthemes: -94.7 KiB
kio: -783.0 KiB
kitemviews: -61.1 KiB
kjobwidgets: -38.5 KiB
knotifications: -49.6 KiB
kservice: -63.6 KiB
kwallet: -35.5 KiB
kwidgetsaddons: -493.0 KiB
kwindowsystem: -211.3 KiB
libdatrie: -46.9 KiB
libepoxy: -1.6 MiB
libglvnd: -2.2 MiB
libice: -38.4 KiB
libproxy: -16.7 KiB
libreoffice-kde-dependencies: -152.8 KiB
libselinux: -692.4 KiB
libsepol: 3.8.1 → ∅, -2.7 MiB
libsm: -21.1 KiB
libthai: -55.8 KiB
liburcu: -375.8 KiB
libxcb-image: -36.0 KiB
libxcb-util: -14.4 KiB
libxcb-wm: -142.1 KiB
libxcursor: -15.1 KiB
libxdmcp: -10.3 KiB
libxfixes: -9.8 KiB
libxft: -19.9 KiB
libxi: -59.2 KiB
libxkbcommon: -395.2 KiB
libxml2: -403.0 KiB
libxrandr: -18.9 KiB
libxslt: -173.2 KiB
lksctp-tools: 1.0.21 → ∅, -359.7 KiB
lndir: 1.0.5 → ∅, -23.9 KiB
lttng-ust: -239.9 KiB
mariadb-connector-odbc: 3.2.6 → ∅, -1.6 MiB
md4c: -55.5 KiB
pango: -1.5 MiB
pcre2: -346.2 KiB
pipewire: -942.4 KiB
plasma-wayland-protocols: 1.19.0 → ∅, -221.5 KiB
psqlodbc: 17.00.0006 → ∅, -1.2 MiB
qtbase: -59.8 KiB
qtdeclarative: -111.0 KiB
qtlanguageserver: 6.10.0 → ∅, -3.8 MiB
qtmultimedia: -21.1 KiB
qtquick3d: -25.6 KiB
solid: -107.2 KiB
sqlite-connector-odbc: 0.9993 → ∅, -350.4 KiB
systemd: -251.2 KiB
util-linux: -261.9 KiB
vulkan-headers: 1.4.328.0 → ∅, -31.3 MiB
vulkan-loader: -9.6 KiB
wayland: -460.7 KiB
wayland-scanner: 1.24.0 → ∅, -210.0 KiB
zstd: -219.9 KiB
```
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
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/338498
base-commit: 8af15d2386bc2f75ff767c472dd74fd00d8c410c
