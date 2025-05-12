From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] duckdb: fix cross compilation
Date: Mon, 12 May 2025 23:16:23 +0000
Message-ID: <406608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406608
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DuckDB normally builds and executes a target-platform probe during CMake configuration, which breaks cross compilation without an emulator. Set `DUCKDB_EXPLICIT_PLATFORM` from the nixpkgs host platform and only build or run tests when the build platform can execute host binaries. This also removes JDBC and ODBC options that DuckDB no longer recognizes.

This replaces the stale parts of the original PR: DuckDB now uses GNUInstallDirs, #444225 introduced the current source update workflow, and the Darwin deployment-target workaround is no longer needed.

Validation:

- Built `duckdb` on x86_64-linux, ran its full `installCheck` suite, and smoke-tested the CLI.
- Cross-built `pkgsCross.aarch64-multiplatform.duckdb`; the resulting AArch64 artifacts use `linux_arm64`.
- Built `python313Packages.duckdb`; 3316 tests passed, with 42 skipped and 9 expected xfails.
- Ran `nix fmt` and `git diff --check`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux (cross-compiled from x86_64-linux)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/406608
base-commit: dcd6b53dfd665be6ae55282629a97217c724deea
