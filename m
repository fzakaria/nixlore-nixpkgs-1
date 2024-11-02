From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] bump signal export to 3.2.2
Date: Sat, 02 Nov 2024 10:56:12 +0000
Message-ID: <353086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353086
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update signal-export to version 3.2.0

## Why
signal-desktop has changed a lot since signal-export 1.8.2 and therefore signal-export changed as well.

## Things done

- update version to 3.2.0
- change pypi package name (`signal_export` instead of `signal-export` since otherwise the tarball is not found)
- add dependencies that where missing (see [pyproject.toml](https://github.com/carderne/signal-export/blob/main/pyproject.toml#L36))
- switch build-backend to pdm-backend (see [pyproject.toml](https://github.com/carderne/signal-export/blob/main/pyproject.toml#L58)

### Fixes missing
- dependency for sqlcipher is [sqlcipher3-wheels](https://github.com/carderne/signal-export/blob/main/pyproject.toml#L37) which is basically the same code as pysqlcipher3 but the nix build fails with 
```
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for signal_export-3.2.0-py3-none-any.whl
  - sqlcipher3-wheels not installed
```
I am not proficiant enough to package sqlcipher3**-wheels** and I am also unsure if it is a good idea since maybe the "wheels"-wrapping this provides should rather be done in nixpkgs at python312Packages.sqlcipher3 or in signal-export?
## Checks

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
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage) (not applicable, no usages)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [-] (Package updates) Added a release notes entry if the change is major or breaking (not major)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/353086
base-commit: 2d2b2dd2e2d0cc73ba3fb2f484853119264abde6
