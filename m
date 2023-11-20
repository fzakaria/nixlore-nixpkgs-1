From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] inter: 3.19 -> 4.0
Date: Mon, 20 Nov 2023 05:08:00 +0000
Message-ID: <268638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268638
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Inter released its 4.0 version (https://github.com/rsms/inter/releases/tag/v4.0), with

> - Six additional "Display" designs, assigned to an opsz variable-font axis, exposed as a second family "Inter Display" as static fonts.
> - Several new OpenType features
> - Humanist-style italics
> - Many technical changes (UPM changed to 2048, refined metrics, many improved features, etc)

The structure of the release zip also made a change, as shown below:
```
 ├──extras
 │  ├──otf
 │  │  └──Inter-*.ttf
 │  ├──ttf
 │  │  └──Inter-*.ttf
 │  └──woff-hinted
 ├──help.txt
 ├──Inter.ttc
 ├──InterVariable-Italic.ttf
 ├──InterVariable.ttf
 ├──LICENSE.txt
 └──web
    ├──Inter-*.woff2
    └──inter.css
```
Our packaging for 3.* versions installed all otf files. Now that Inter put ttc in their release, I chose to install `Inter.ttc` instead of 36 otf files. Also I added `InterVariable-Italic.ttf` and `InterVariable.ttf` to our packaging (in fact they already have appeared in 3.* releases). Note that Inter Variable uses “Inter Variable” family name instead of sharing “Inter” family name, including them would not cause conflicts.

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268638
base-commit: 951afedbb62b6a71413cb44314827eca6a1f0f3a
