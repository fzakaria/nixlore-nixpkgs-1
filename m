From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] idris2Packages.buildIdris: add retroactive support for building a whole dependency tree with source
Date: Sat, 26 Oct 2024 20:13:32 +0000
Message-ID: <351520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351520
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another refactor that looks like more changes than it is if you glance at the GitHub line-changes.

This PR does two things primarily:
1. Support a passthru `withSource` attribute that can be used to take a derivation that would build without source and instead build it with source. This allows a project to depend on any number of packages built without source but then also have a developer shell that exposes all dependency sources to IDE integrations with a line as simple as `inputsFrom = [ myPkg.withSource ];`
2. Add a `library'` attribute to the output of `buildIdris` alongside the existing `library` attribute to make it less awkward to do the default thing of building without source (which I think is even more appealing now than ever before given the `withSource` attribute). If this were the first iteration of things, I would want `library` to just be what `library'` is, but it's easy enough to maintain compatibility here so I decided to.

For example, one might have the following `default.nix` and `shell.nix` (note the use of `library'` in `default.nix` and `withSource` in `shell.nix`):
```nix
# default.nix
let
  inherit (pkgs) idris2Packages;

  someIdrisLibrary =
    idris2Packages.buildIdris {
      ipkgName = "some-library";
      src  = ./some-lib;
      idrisLibraries  = [ ];
    };

  myPkg =
    idris2Packages.buildIdris {
      ipkgName = "my-pkg";
      src  = ./.;
      idrisLibraries  = [ someIdrisLibrary ];
    };
in
myPkg.library'
```
```nix
# shell.nix
let
  myPkg = import ./.;
in
mkShell {
  inputsFrom = [ myPkg.withSource ];
}
```
This would conveniently mean no source code is packaged with the library by default but when used in a developer shell source code could be requested (for all dependencies, even indirect ones).

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/351520
base-commit: 8195804e5d6ae11e8b1f309f0347dc8115e44f32
