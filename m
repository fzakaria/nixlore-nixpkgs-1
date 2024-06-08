From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cmake: fix strictDeps
Date: Sat, 08 Jun 2024 09:26:12 +0000
Message-ID: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

patch cmake (and meson) to use a new `NIXPKGS_CMAKE_PREFIX_PATH` variable which is like `CMAKE_PREFIX_PATH` but doesn't provide a search path to `find_program`

cmake uses `CMAKE_PREFIX_PATH` to search for libraries, header files, binaries, cmake modules, etc. This is mostly fine except for binaries. We set `CMAKE_PREFIX_PATH` to the derivation output locations, which results in cmake finding and using binaries which are not set in PATH. when strictDeps is true, nativeBuildInputs is not added to `CMAKE_PREFIX_PATH` but buildInputs so binaries are first searched for in the buildInputs packages before falling back to PATH.

This change attempts to fix the cmake search path such that cmake will only locate binaries accessible via PATH.

the meson patch is required when it falls back on cmake to find modules, it needs to know about the `NIXPKGS_CMAKE_PREFIX_PATH` env variable.

the following PRs fix various packages that enable `strictDeps` but fail to build due to packages missing from `nativeBuildInputs`

- https://github.com/NixOS/nixpkgs/pull/324545
- https://github.com/NixOS/nixpkgs/pull/324951
- https://github.com/NixOS/nixpkgs/pull/329977

### testing
- 908 builds where cmake in nativeBuildInputs and  strictDeps set
- 54 builds where cmake + meson in nativeBuildInputs
- random sample of 865 builds where cmake in nativeBuildInputs and strictDeps not set (out of 3480 attributes)

tests were usually run on master with the cmake modifications contained in a new cmake2 package to skip unnecessary rebuilds. packages that required cmake were then built using an override to the modified cmake or manually edited/hacked when overriding was not supported, eg:
```
# breaks with clang when using strictDeps and unmodified cmake
nix-build -E 'with import ./.{}; castxml.override { stdenv = clangStdenv; cmake = cmake2; }'
# meson build but uses cmake to locate packages
nix-build -E 'with import ./.{}; wf-touch.override { cmake = cmake2; meson = meson2; }'
[...]
```
packages that require cmake were found using a variation of the following script run from the root of the source tree
example script to get a json list of packages using cmake but not strict deps
```sh
nix-instantiate --show-trace --eval --strict --json -A devs - <<EOF
{
  paths ? (import ./pkgs/top-level/release-attrpaths-superset.nix { }).paths,
  pkgs ? (import ./. { }),
}:

let
  inherit (pkgs) lib;
  inherit (builtins) currentSystem tryEval;

  usesCmake =
    let
      isCmakeOverridable = p: p ? override && lib.hasAttr "cmake" (lib.functionArgs p.override);

      hasCmakeNativeBuildInputs =
        p: p ? nativeBuildInputs && lib.lists.any (x: x == pkgs.cmake) p.nativeBuildInputs;

      usesCmake' =
        p:
        p != null
        && !(p.strictDeps or false)     # reverse logic to get list of only strict deps
        && !(p.meta.broken or false)
        && isCmakeOverridable p         # comment out remove overrideable filter 
        && lib.meta.availableOn p currentSystem
        && hasCmakeNativeBuildInputs p;
    in
    path: (tryEval (usesCmake' (lib.attrByPath path null pkgs))).value;
in
{
  devs = map (f: lib.concatStringsSep "." f) (lib.filter usesCmake paths);
}
EOF
```
then iterate over the packages (or a sample of) passing in the modified `cmake2`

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
GitHub: https://github.com/NixOS/nixpkgs/pull/318226
base-commit: 066521b9bcec23ca6cfbf18da3099886d8c7390a
