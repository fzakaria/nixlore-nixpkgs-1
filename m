From: "6t8k" <6t8k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] geany: 1.38 -> 2.0
Date: Sat, 04 Nov 2023 01:11:52 +0000
Message-ID: <265362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265362
X-GitHub-Login: 6t8k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Highlights from https://www.geany.org/news/geany-20-is-out/:

- Split "session data" into session.conf, preferences are written to and read from geany.conf.
- Require GTK 3.24.
- Simplify project creation from existing directories with sources.
- Update Scintilla to 5.3.7 and Lexilla to 5.2.7.
- Use "Prof-Gnome" GTK theme by default on Windows for a better experience, the "Adwaita" theme can still be activated.
- Sync many parsers from the Universal Ctags project, this leads to updated symbol parsers.
- Many updated filetypes: Kotlin, Markdown (Robert Di Pardo), Nim (Zoom), PHP, Python.
- New filetypes: AutoIt (Skif-off), GDScript (David Yang).
- Updated translations: cz, da, de, fr, es, kk, lv, it, nl, pt, si, sk, ru, ua.

Full release notes:
https://www.geany.org/documentation/releasenotes/2.0/

Change the license indication on this occasion; the correct one to use is `GPL-2.0-or-later`, as indicated in [`README`](https://github.com/geany/geany/tree/2.0.0#license).

Geany now supports building via Meson, which is declared experimental at the time of writing; Autotools is still the default [(see here)](https://github.com/geany/geany/pull/2761/commits). I kept using Autotools for now.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/265362
base-commit: 2251d8ffde6ad42897b7c97c51e117a2c6ec7f23
