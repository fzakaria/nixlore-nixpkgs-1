From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.smp: 4.1.0 -> 4.3.0; python3Packages.smpclient: 7.0.1 -> 7.5.0; smpmgr: 0.18.1 -> 0.20.3
Date: Tue, 01 Dec 2026 17:19:58 +0000
Message-ID: <596191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596191
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201171958.1xrfNZjs72SLL5C3l-HbaOgCcMNGTQkChncVtwl1l3o@z>

Update the SMP stack together, because each package needs the one before it:

- python3Packages.smp: 4.1.0 -> 4.3.0 (https://github.com/JPHutchins/smp/compare/4.1.0...4.3.0)
- python3Packages.smpclient: 7.0.1 -> 7.5.0 (https://github.com/intercreate/smpclient/compare/7.0.1...7.5.0), needs `smp>=4.3.0`
- smpmgr: 0.18.1 -> 0.20.3 (https://github.com/intercreate/smpmgr/compare/0.18.1...0.20.3), pins `smpclient[all]==7.4.0`

Packaging changes:
- smp: the build backend is now hatchling + hatch-vcs. `eval-type-backport` and the `cbor2` relax are removed.
- smpclient: adds the new `bumble` extra (`bumble`, `libusb1`, `platformdirs`) with `pythonRelaxDeps = [ "bumble" ]` (upstream pins 0.0.228, nixpkgs has 0.0.236; the bumble transport tests pass). The `hci_firmware` extra is not packaged: it needs `zephyr-4.4.0-hci` and prebuilt firmware packages that are not in nixpkgs. smpclient imports it only when needed.
- smpmgr: the `typer` relax is removed, and `rich` is added as a direct dependency. The `smpclient` relax stays: 0.20.3 pins `smpclient==7.4.0`, but its `upload(image, slot)` call works with 7.5.0 and gives only a DeprecationWarning.

API changes: smp 4.3.0 removes `MCUbootModeQueryResponse`, `BootloaderInformationReadRequest.query` and `BootloaderInformationReadResponse.response` (use `MCUbootModeReadRequest`). smpclient moves the `mcuboot` classes from pydantic dataclasses to stdlib dataclasses, and 7.5.0 renames the `slot` argument of `upload()` to `image` (`slot` is deprecated, not removed). The smpmgr CLI only adds things (`image slot-info`, SHA512 image hash TLV).

nixpkgs-review also built esphome and esphome-device-builder; the esphome tests pass with smpclient 7.5.0.

Tests: smp 41103 passed; smpclient 415 passed, 345 skipped (QEMU integration and `hci_firmware`); smpmgr 63 passed, 13 deselected (QEMU e2e). `smpmgr --help`, `--version` and `image --help` work.

Backport to release-26.11: it keeps the stable SMP stack in sync with master. esphome 2026.11.2 on release-26.11 asks for `smpclient==7.3.0` and `smp==4.2.0`, but builds against 7.0.1 and 4.1.0 with `pythonRelaxDeps = true`. smp 4.3.0 removes public API, but no package in nixpkgs uses it. The commits cherry-pick cleanly onto release-26.11, and smp, smpclient, smpmgr and esphome build there (esphome: 13202 passed).

## Things done


- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. Claude Code (claude-opus-5-5) did the update, the tests, and drafted this description. Each commit has an `Assisted-by:` trailer. Tested on x86_64-linux only.
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/596191
base-commit: f8d517c1692478ed10a41345969371411e944432
