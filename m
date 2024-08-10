From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodePackages."@astrojs/language-server": fix alias
Date: Sat, 10 Aug 2024 17:53:06 +0000
Message-ID: <333736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333736
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After comment here:
https://github.com/NixOS/nixpkgs/commit/d128948f8c908057d56078380c797df14b6c4237#commitcomment-145244043

Before:
```
$ nix build --no-link --print-out-paths -Lf. nodePackages."@astrojs/language-server"
error:
       … while evaluating a branch condition

         at /home/doron/repos/nixpkgs/pkgs/development/node-packages/aliases.nix:20:5:

           19|   removeDistribute = alias: with lib;
           20|     if isDerivation alias then
             |     ^
           21|       dontDistribute alias

       … while evaluating a branch condition

         at /home/doron/repos/nixpkgs/pkgs/development/node-packages/aliases.nix:13:5:

           12|   removeRecurseForDerivations = alias: with lib;
           13|     if alias.recurseForDerivations or false
             |     ^
           14|     then removeAttrs alias ["recurseForDerivations"]

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Alias @astrojs/language-server is still in node-packages.nix
```
After:
```
$ nix build --no-link --print-out-paths -Lf. nodePackages."@astrojs/language-server"
/nix/store/6pizaxb3ixh17y34i0zdmi9l9caijddm-astro-language-server-2.10.0
$ nix build --no-link --print-out-paths -Lf. astro-language-server
/nix/store/6pizaxb3ixh17y34i0zdmi9l9caijddm-astro-language-server-2.10.0
```
## Description of changes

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
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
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
GitHub: https://github.com/NixOS/nixpkgs/pull/333736
base-commit: 2d2404abaf133fe2e2438bff4b58a177ab35753d
