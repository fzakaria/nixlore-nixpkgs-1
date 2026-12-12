From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.gdcm: fix build with swig 4.5
Date: Sat, 12 Dec 2026 04:59:40 +0000
Message-ID: <601166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601166
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤖 Authored by Claude on Mike's behalf

`python3Packages.gdcm` has failed on Hydra since the move to swig 4.5.1 (e.g. https://hydra.nixos.org/build/355881636), taking `dicom2nifti` with it. SWIG 4.5 dropped its Python 2 compatibility macros, and GDCM's hand-written typemaps in `gdcmswig.i` and `gdcmcommon.i` still call `PyInt_FromLong` and `PyString_AsString`/`PyString_Size`.

This fetches the pending upstream fix, malaterre/GDCM#232, which replaces them with `PyLong_FromLong` and `PyBytes_*`. Those are what SWIG's old Python 3 compat macros expanded to, so behaviour is unchanged. The patch only applies when `enablePython` is set, so C++ `gdcm` and its dependents don't rebuild (the drv hash is identical to master's).

The matching itk fix is in #593451.

AI disclosure: Claude Code (Claude Opus 5.5) found the upstream patch, prepared the change and ran the builds.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
    - built `python313Packages.gdcm`, `python314Packages.gdcm`, `python313Packages.dicom2nifti`, `python314Packages.dicom2nifti`; `gdcm` unchanged
    - on both Pythons, checked the patched typemaps: `DataElement.SetByteStringValue()` keeps embedded NULs and `Image.GetDimensions()` returns ints; `import dicom2nifti` works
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601166
base-commit: c36d665a6687909fb8de62ed1552e59c5b8ce1a0
