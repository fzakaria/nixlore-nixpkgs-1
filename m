From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.sphinx-lint: init at 1.1.0; sphinx-lint: use python3Packages.sphinx-lint
Date: Tue, 24 Nov 2026 23:15:02 +0000
Message-ID: <592731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592731
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124231502.Qp1b07Lm_lykO4odhHQnKqQXrUAqJsNjnazJyh26Oio@z>

Make [sphinx-lint](https://github.com/sphinx-contrib/sphinx-lint) available as a Python library. The top-level `sphinx-lint` now uses `python3Packages.toPythonApplication python3Packages.sphinx-lint`, as the Python section of the manual recommends.

Reason: Zephyr lists `sphinx-lint` in its Python requirements. Users that build a Zephyr environment with `python3.withPackages` (for example nix-community/zephyr-nix) cannot get it from nixpkgs at the moment, so they must keep their own package.

The first commit moves the derivation without changes. It only adds `pythonImportsCheck` and `meta.changelog`. A separate commit then bumps the package to 1.1.0, the latest upstream release ([changelog](https://github.com/sphinx-contrib/sphinx-lint/releases/tag/v1.1.0): faster checks, Python 3.15/3.16 support, Python 3.10 dropped). The new benchmark tests use the `benchmark` fixture from `pytest-codspeed`, so it is now in `nativeCheckInputs`.

Testing (x86_64-linux only):
- `nixpkgs-review pr 592731`: `sphinx-lint`, `python313Packages.sphinx-lint` and `python314Packages.sphinx-lint` build. 145 tests pass, 1 skipped.
- `python3.withPackages (ps: [ ps.sphinx-lint ])`: `import sphinxlint` works, and the metadata version is 1.1.0.
- `sphinx-lint --version` prints `sphinx-lint 1.1.0`, and `--help` works. On a test `.rst` file it reports the expected errors and exits with code 1.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/592731
base-commit: bed47b2250a66c8078a3a6e421ff5f56a8d40b42
