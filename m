From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/systems: elaborate properly with non-matching system / config / parsed args
Date: Sun, 27 Oct 2024 09:29:18 +0000
Message-ID: <351608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351608
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is broken out of #303849, because even if that PR has stalled for now, imho it's still useful to fix `lib.systems.elaborate`.

---

When elaborating a system with both `config` and `system` arguments given, they might not match the `parsed` results.  Example:
```
elaborate {
  config = "i686-unknown-linux-gnu";
  system = "x86_64-linux";
}
```
This would result in a parsed system for i686, because the `config` argument is preferred.  But since `// args //` comes **after** system has been inferred from parsed, it is overwritten again.  This results in `config` and `parsed` all pointing to i686, while `system` still tells the story of x86_64.

Inconsistent arguments can also be given when passing `parsed` directly. This happened in stage.nix for the various package sets.

The solution is simple: One of the three arguments needs to be treated as the ultimate source of truth.  `system` can already be losslessly extracted from `parsed`.  However, `config` currently can not, for example for various -mingw32 cases.  Thus everything must be derived from `config`.

To do so, `system` and `parsed` arguments are made non-overrideable for `lib.systems.elaborate`.  This means, that `system` will be used to parse when `config` is not given - and `parsed` will be ignored entirely (why elaborate an already elaborated system anyway?).

The `systemToAttrs` helper is exposed on `lib.systems`, because it's useful to deal with top-level `localSystem` / `crossSystem` arguments elsewhere (not in this PR).

@NixOS/stdenv

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/351608
base-commit: eae1f319687b356ea6e33764086f375e82575dfe
