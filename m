From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] nixpkgs-manual: init
Date: Mon, 13 May 2024 20:23:06 +0000
Message-ID: <311459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311459
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

Make it easier and more natural to build the contents of the `doc/` directory.

## Description of changes

- [x] Reshape the derivations from `doc/` to `callPackage` style.
- [x] When needed, extract a derivation into its own file.
- [x] Organize them under the `nixpkgs-manual` name.
- [x] Make `doc/default.nix` and `doc/shell.nix` forward to them.

The diff is pretty chunky, but it's not too bad when you have the old and new side by side... sadly GitHub makes this pretty impossible.

Incidental changes:

- [x] `nixfmt` on new files
- [x] `stdenvNoCC` instead of `stdenv` as appropriate
- [x] Derivations accessible through `passthru`

## Why not `pkgs/by-name`?

Because it has a rule that packages in `pkgs/by-name` cannot refer to files outside their own directory, which this obviously needs to do. I've opened https://github.com/NixOS/nixpkgs-check-by-name/issues/64 to ideate about this use case -- it's not broad, but it would be nice -- but in the meantime, this derivation can't use `pkgs/by-name`.

The CI failure says that merging won't break the main branch.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [x] `nix-build doc/`
  - [x] `nix-build -A nixpkgs-manual`
  - [x] `pushd doc/ && nix-shell`
  - [x] On master, `nix-build doc/`, on branch `nix-build doc/`, and then `diffoscope <original> <new>` (no changes except `nix-support/hydra-build-products`)
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/311459
base-commit: aba92693322a12bf326bf693b346386c83d90734
