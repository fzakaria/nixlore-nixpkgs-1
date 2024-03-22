From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dyalog: 18.2.45405 -> 19.0.48958
Date: Fri, 22 Mar 2024 21:37:16 +0000
Message-ID: <298174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298174
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Duplicate PR: https://github.com/NixOS/nixpkgs/pull/297932

This PR bumps the `dyalog` package to the latest version (19.0)

Note: this is an unfree package. To build it locally, set `NIXPKGS_ALLOW_UNFREE=1` and make sure the `acceptLicense` value is `true` (I recommend editing `package.nix` to set it to `true` while testing)
Note for those unfamiliar with the program: You can exit by typing `)Off`

Changes:
- bump version
- use `hash` instead of `sha256`
- use a better patch for `dyalogscript`
  - (the previous one was pretty silly, because it only contained the edited lines, now I know better not to do that anymore)
- remove the `mapl` patch, because it wasn't really needed anyways
- remove `rSupport` related stuff, as upstream dropped R support (`rconnect.ws` no longer exists)
- remove unnecessary lines from `makeWrapperArgs`, which are automatically set now
- swap `glib` for `stdenv.cc.cc.lib` (I confused `glibc` with `glib` when I originally added this)
- use `dotnet-sdk_8`, remove unneeded patch, copy new dll
- copy new directories and files
- update `htmlRendererSupport` related deps and files
- use the provided `dyalog.desktop` file instead of manually creating one using `makeDesktopItem`
- use bash for loop for `makeWrapper` logic
- make sure `ncurses5` and `libGL` are able to be `dlopen`-ed

---
A weird thing I found was when `htmlRendererSupport` was enabled, closing the interpreter with `)Off` didn't actually terminate the process.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/298174
base-commit: f6b397eed0767da4c99441853573dbf2a5f2ff8f
