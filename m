From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pass: add `extraExtensions` argument
Date: Tue, 21 May 2024 15:09:20 +0000
Message-ID: <313420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313420
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The current implementation is cumbersome for extension overlays for the
reason that it passes the `passExtensions` attribute set to the user
function; thus, any addition to `pass.passthru.extensions` is ignored.

By adding the `extraExtensions` argument, we allow overlays to easily
add or override pass' extensions without the need of overriding the
`withExtensions` function.

### `nixpkgs-review rev HEAD`

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages built:

- git-credential-manager
- krunner-pass
- pass
- pass-nodmenu
- pass-wayland
- passExtensions.pass-audit
- passExtensions.pass-audit.man
- passExtensions.pass-import
- passExtensions.pass-import.dist
- passff-host
- python311Packages.bundlewrap-pass
- python311Packages.bundlewrap-pass.dist
- python311Packages.keyring-pass
- python311Packages.keyring-pass.dist
- python312Packages.bundlewrap-pass
- python312Packages.bundlewrap-pass.dist
- python312Packages.keyring-pass
- python312Packages.keyring-pass.dist
- qtpass
- rofi-pass
- rofi-pass-wayland
- tessen
- wofi-pass

### Note for reviewers

The following code may be used to test the addition of new extensions --- or any
package for the purposes of testing, as is the case below with the `hello`
package:
```bash
nix-build -E '
    let
        pkgs = import ./. {};
        overwrittenPass = pkgs.pass.override (_: {
          extraExtensions = {
            inherit (pkgs) hello;
          };
        });
    in
    overwrittenPass.withExtensions (ext: [ext.pass-otp ext.hello])
'
```
## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/313420
base-commit: bead0f5c8d7b62ddc30c23c60605c018d3abdd92
