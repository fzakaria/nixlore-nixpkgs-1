From: "dimitrijer" <dimitrijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ocamlPackages.janestreet: 0.16 -> 0.17
Date: Mon, 22 Jul 2024 16:53:40 +0000
Message-ID: <329201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329201
X-GitHub-Login: dimitrijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Add version v0.17 of janestreet libraries.

Release announcement: https://discuss.ocaml.org/t/ann-v0-17-release-of-jane-street-packages/14717

Additional changes required for some packages to compile against new v0.17 libraries:

* Updated `ocamlPackages.bistro` to latest unstable
* Updated `ocamlPackages.dbf` to v0.2.0
* Have older `ocamlformat` library / binary compile against v0.15 to avoid compatibility issues
* Compatibility patches added for:
  * `flitter`
  * `merge-fmt`
  * `ocamlPackages.camlimages`
  * `ocamlPackages.cfstream`
  * `ocamlPackages.genspio`
  * `ocamlPackages.tdigest`

Notes:
* `krb` library (https://github.com/janestreet/krb) has been archived, and is thus not included.
* Version 0.17 of `pythonlib` library (https://github.com/janestreet/pythonlib) has yet to be released, and is thus not included.

Build log:
```
15 packages added:
ocamlPackages.async_log (init at 0.17.0) ocamlPackages.capitalization (init at 0.17.0) ocamlPackages.codicons (init at 0.17.0) ocamlPackages.gel (init at 0.17.0) ocamlPackages.legacy_diffable (init at 0.17.0) ocamlPackages.ocaml_intrinsics_kernel (init at 0.1
7.0) ocamlPackages.ocaml_openapi_generator (init at 0.17.0) ocamlPackages.ppxlib_jane (init at 0.17.0) ocamlPackages.ppx_diff (init at 0.17.0) ocamlPackages.ppx_embed_file (init at 0.17.0) ocamlPackages.ppx_quick_test (init at 0.17.0) ocamlPackages.ppx_string
_conv (init at 0.17.0) ocamlPackages.uopt (init at 0.17.0) ocamlPackages.versioned_polling_state_rpc (init at 0.17.0) ocamlPackages.virtual_dom_toplayer (init at 0.17.0)

547 packages updated: <snip>

3 packages removed:
ocaml5.1.1-diffable (†0.16.0) ocaml5.1.1-krb (†0.16.0) ocaml5.1.1-pythonlib (†0.16)

<snip>

  2 packages marked as broken and skipped:
  ocamlPackages.biocaml ocamlPackages.torch

  2 packages failed to build:
  dune-release opam-publish

  565 packages built: ...
```
Both `dune-release` and `opam-publish` seem to be broken in `master`.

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/329201
base-commit: 04b544137c0c2c46efa02503b55eb626e4c029b8
