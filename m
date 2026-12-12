From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.gcovr: init at 8.4; gcovr: use python3Packages.gcovr
Date: Sat, 12 Dec 2026 13:23:31 +0000
Message-ID: <601345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601345
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make [gcovr](https://gcovr.com/) available as a Python library: `python3Packages.gcovr`. The top-level `gcovr` now uses `python3Packages.toPythonApplication python3Packages.gcovr`, as the Python section of the manual recommends.

Reason: Zephyr lists `gcovr>=8.0` in its Python requirements. Environments that are built with `python3.withPackages` (for example nix-community/zephyr-nix) need it as a Python package. This is one of a set of PRs for the Zephyr Python requirements, the first was #592731 (sphinx-lint).

The derivation is the same as before. It was already built with `buildPythonPackage`. The version stays at 8.4, I did not touch #485804 (8.4 -> 8.6).

Testing (x86_64-linux only):
- `python3Packages.gcovr` and `gcovr` build and the tests pass.
- `gcovr --version` prints `gcovr 8.4`. On a small C program built with `gcc --coverage`, `gcovr` prints the expected coverage report.
- `python3.withPackages (ps: [ ps.gcovr ])`: `import gcovr` works.

AI disclosure: An LLM agent (Claude Code) wrote this change and the PR description. I review it before I mark the PR as ready.

## Things done


- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601345
base-commit: aa927a1a636d8064ab0d0a955d376287ebaad315
