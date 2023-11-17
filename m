From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] phpExtensions.php-spx: change pname to spx
Date: Fri, 17 Nov 2023 11:53:32 +0000
Message-ID: <268098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268098
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

When building `php-spx`, the produced extension file is `spx.so` not `php-spx.so`:
```
/nix/store/ricyjysr2jffw0xbmxgg10z9jf7kwv06-php-spx-0.4.14/lib/php/extensions/spx.so
```
Which has an impact on the way it is loaded by PHP.
```
Warning: PHP Startup: Unable to load dynamic library '/nix/store/88f5fshy31ch86rvflzi23xckbj817fa-php-php-spx-0.4.14/lib/php/extensions/php-spx.so' (tried: /nix/store/88f5fshy31ch86rvflzi23xckbj817fa-php-php-spx-0.4.14/lib/php/extensions/php-spx.so (/nix/store/88f5fshy31ch86rvflzi23xckbj817fa-php-php-spx-0.4.14/lib/php/extensions/php-spx.so: cannot open shared object file: No such file or directory), /nix/store/pvrivfmj6dklidqqmkviyh8v668xvbcf-php-8.2.12/lib/php/extensions//nix/store/88f5fshy31ch86rvflzi23xckbj817fa-php-php-spx-0.4.14/lib/php/extensions/php-spx.so.so (/nix/store/pvrivfmj6dklidqqmkviyh8v668xvbcf-php-8.2.12/lib/php/extensions//nix/store/88f5fshy31ch86rvflzi23xckbj817fa-php-php-spx-0.4.14/lib/php/extensions/php-spx.so.so: cannot open shared object file: No such file or directory)) in Unknown on line 0
```
We can see here how it is used in the PHP derivation:
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/php/generic.nix#L100
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/php/generic.nix#L131

And [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/php/build-pecl.nix#L20) how the function `buildPecl` is computing the extension name.

A verification in the `buildPecl` checkPhase could be added to make sure the extensionName is found in the `out` folder.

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268098
base-commit: fae7198d73783051aae436f84bb91bd9932a6f6d
