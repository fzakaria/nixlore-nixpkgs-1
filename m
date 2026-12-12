From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.gitlint-core: init at 0.19.1; gitlint: use python3Packages.gitlint-core
Date: Sat, 12 Dec 2026 13:23:34 +0000
Message-ID: <601346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601346
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make [gitlint](https://jorisroovers.com/gitlint/) available as a Python library: `python3Packages.gitlint-core`. The top-level `gitlint` now uses `python3Packages.toPythonApplication python3Packages.gitlint-core`, as the Python section of the manual recommends.

Reason: Zephyr lists `gitlint-core` in its Python requirements. Environments that are built with `python3.withPackages` (for example nix-community/zephyr-nix) need it as a Python package. This is one of a set of PRs for the Zephyr Python requirements, the first was #592731 (sphinx-lint).

The attribute name follows the PyPI name `gitlint-core`, because the derivation builds the `gitlint-core/` directory of the upstream repository. The PyPI `gitlint` package is only a wrapper that pins the dependencies. Thus the derivation name of the top-level `gitlint` changes from `gitlint-0.19.1` to `python3.14-gitlint-core-0.19.1`. The derivation is otherwise the same as before.

Testing (x86_64-linux only):
- `python3Packages.gitlint-core` and `gitlint` build. 201 tests pass, and `versionCheckHook` passes.
- `gitlint --version` prints `gitlint, version 0.19.1`. In a test repository it reports the expected violations and exits with code 4.
- `python3.withPackages (ps: [ ps.gitlint-core ])`: `import gitlint` works, and the metadata version is 0.19.1.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/601346
base-commit: aa927a1a636d8064ab0d0a955d376287ebaad315
