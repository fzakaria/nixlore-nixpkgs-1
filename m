From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] snagboot: 2.4 -> 3.1.0; snagboot-cli: init at 3.1.0
Date: Tue, 01 Dec 2026 17:27:06 +0000
Message-ID: <596196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596196
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201172706.7aaMdF6dXsN-52n64ZOaCLDTnCq8bMX3-ox2bwTB8TY@z>

Update snagboot from 2.4 to 3.1.0, and add `snagboot-cli` (snagboot without the snagfactory GUI). This also fixes the build: 2.4 fails on master and on release-26.11 with `pylibfdt not installed` in the runtime dependency check.

Changelog: https://github.com/bootlin/snagboot/releases/tag/v3.0.1, https://github.com/bootlin/snagboot/releases/tag/v3.1.0
Diff: https://github.com/bootlin/snagboot/compare/v2.4...v3.1.0

Packaging changes:
- `pythonRemoveDeps = [ "pylibfdt" ]` replaces the relax. `python3Packages.libfdt` installs no dist-info, so a relax cannot satisfy the check. `libfdt` stays in `dependencies`.
- The `swig` remove entry is gone; upstream does not list `swig`.
- snagfactory now uses PySide6 + QML. `pyside6` is now a dependency (no longer an optional `gui` extra), and the programs are wrapped with the Qt environment (`qtbase`, `qtdeclarative`, `qtwayland` on Linux). Before, the installed `snagfactory` did not start: without the extra it asked to install `snagboot[gui]`, and with `pyside6` it failed with `module "QtQuick.Dialogs" is not installed`. This makes the closure grow from 224 MiB to 1.9 GiB (mostly the PySide6 closure). `postPatch` removes the `PySide6_Essentials` line (and `PySide6_Addons`, which 3.1.0 already dropped) from `gui-requirements.txt`, because the nixpkgs `pyside6` does not supply metadata with those names and snagfactory checks that file at import time.
- The upstream unit tests (including the new TH1520 recovery test) now run with `pytestCheckHook`, and `pythonImportsCheck` covers `snagrecover` and `snagflash`.
- New `withGui` argument (default `true`). New package `snagboot-cli` = `snagboot.override { withGui = false; }`: no PySide6/Qt, no Qt wrapping, no `snagfactory` program. Closure 224 MiB. Both packages share one definition. `passthru.tests.version` now uses `finalAttrs.finalPackage`, so each variant tests its own output.

Changes that users can see:
- snagfactory GUI: Kivy -> PySide6. The GUI now works out of the box.
- Console log lines no longer have a timestamp; log files still do.
- No SoC is removed. New: TI K3, bcm2711/bcm2712, AMLogic, AM654x, Renesas RZ/N1, Qualcomm IQ9075, i.MX7Solo, SoC aliases; 3.1.0 adds T-Head TH1520, Zynq7000 JTAG, STM32MP1 SPL first stage. udev rules only get new lines.
- 3.1.0: snagflash drops the deprecated `-i`/`-I` options with `-P fastboot` (use `-P fastboot-uboot`).

Supersedes #561767.

Smoke test (x86_64-linux only): `snagrecover --version`/`--help` and `snagflash --version`/`--help` print v3.1.0; `QT_QPA_PLATFORM=offscreen snagfactory` loads all QML components and runs the event loop with no errors; same checks for `snagboot-cli`, which has only `snagrecover` and `snagflash` in `bin/`; `passthru.tests.version` passes for both; 18 upstream unit tests pass.

## Things done


- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. Claude Code (claude-opus-5-5) did the update, the tests, and drafted this description. The commit has an `Assisted-by:` trailer.
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/596196
base-commit: d3d414c658007b98bfd996345dfa3f7b0ce8f916
