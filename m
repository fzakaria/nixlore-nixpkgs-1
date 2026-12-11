From: "sebsgent" <sebsgent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.pyln-proto: build against bitstring 4.4.0
Date: Fri, 11 Dec 2026 22:02:01 +0000
Message-ID: <601051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601051
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211220201.NrptW9TZpKPwVisRu00umgT2lgWe7YKEIq5L3fNNlBw@z>

Commit `75a6dbf29b` (from #596878) updated `python3Packages.bitstring` from 4.3.1 to 5.0.0. Version 5 removed `ConstBitStream` (see the [bitstring 5 upgrade guide](https://bitstring.readthedocs.io/en/stable/upgrading_to_version_5.html)), which `pyln-proto` 26.06.10 uses in `zbase32.py` and `invoice.py`: its tests fail with an `ImportError`, and the library itself raises an `AttributeError` (at import time on Python 3.13, when called on 3.14). This also breaks `pyln-client`, `pyln-bolt7`, and `pylightning`.

Core Lightning pins `bitstring` 4.4.0 in `uv.lock`, and I (@seberm) agreed with @prusnak to pin it to 4.4.0 here too. This PR adds `python3Packages.bitstring_4` at version 4.4.0 and builds `pyln-proto` against it.

Notes:
- `tibs` was removed from the dependencies because it is only needed by the optional Rust core, and nixpkgs's `tibs` 2.x does not match `<0.6`.
- Putting `pyln-*` and a `bitstring` 5 package into the same environment will fail at build time due to package conflicts (`buildEnv` / `pythonCatchConflictsHook`), though no in-tree package currently does this.
- We can remove `bitstring_4` once Core Lightning updates to `bitstring` 5.

Related:
- https://github.com/bitcoinix/bitcoinix/pull/391#issuecomment-7631998895
- https://github.com/ElementsProject/lightning/issues/9834

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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

Assisted-by: Claude Code (Claude Opus 5.5)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601051
base-commit: 94fb923a2e15c24150fe609b4c403f840a670886
