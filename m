From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nexusmods-app: fix desktop entry
Date: Mon, 30 Jun 2025 14:15:55 +0000
Message-ID: <421259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421259
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/Nexus-Mods/NexusMods.App/pull/3215 (v0.12.0), the upstream desktop entry added a `TryExec` field with a template value. The template value is not valid and must be replaced by downstream packagers.

- General cleanup related to the desktop entry
- Fixes https://github.com/NixOS/nixpkgs/issues/421241
- Adds a regression test to catch future desktop entry issues

## Things done

- nexusmods-app: remove `copyDesktopItems` hook
- nexusmods-app: refactor desktop entry template
- nexusmods-app: set `INSTALL_TRYEXEC` in desktop entry
- nexusmods-app: validate desktop entry

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Tested installing the package adds the menu entry (tested with `nix profile install` and a reboot)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

cc @l0b0 @Henry-Hiles

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/421259
base-commit: 90dcc7c129a4e0803b9e9325e0276dd7e4500581
