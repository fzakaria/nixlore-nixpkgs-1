From: "bretek" <bretek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python312Packages.deepface: build failure due to postPatch substituteInPlace
Date: Fri, 21 Feb 2025 20:34:51 +0000
Message-ID: <384037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384037
X-GitHub-Login: bretek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

python312Packages.deepface fails to build. The path to the OpenCv.py file being patched has changed and the path parsing itself has also changed. These changes were made in [b7c7a5580f892f15a155ccda266a418b4f693e1c](https://github.com/serengil/deepface/commit/b7c7a5580f892f15a155ccda266a418b4f693e1c) and [0bb94a1a112500e9e95e3ac4dcfad7ef77c9e1ef](https://github.com/serengil/deepface/commit/0bb94a1a112500e9e95e3ac4dcfad7ef77c9e1ef) respectively.

### Steps to reproduce

shell.nix:
```nix
{
  pkgs ? import <nixpkgs> { },
  ...
}:
pkgs.mkShell {
  packages = [
    (pkgs.python3.withPackages (python-pkgs: [
      python-pkgs.deepface
    ]))
  ];
}

```
### Expected behaviour

The package should build.

### Screenshots

_No response_

### Relevant log output
```console
error: builder for '/nix/store/pxfgqy9z6nflqlrh0kgqszq25njp7s4c-python3.12-deepface-0.0.93.drv' failed with exit code 1;
       last 19 log lines:
       > Sourcing python-remove-tests-dir-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing python-remove-bin-bytecode-hook.sh
       > Sourcing pypa-build-hook
       > Using pypaBuildPhase
       > Sourcing python-runtime-deps-check-hook
       > Using pythonRuntimeDepsCheckHook
       > Sourcing pypa-install-hook
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/g4lyg6m5b9yaj04n9r6sjipx576wrjxc-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/visual-test.py"
       > Running phase: patchPhase
       > substitute(): ERROR: file 'deepface/detectors/OpenCv.py' does not exist
       For full logs, run 'nix log /nix/store/pxfgqy9z6nflqlrh0kgqszq25njp7s4c-python3.12-deepface-0.0.93.drv'.
error: 1 dependencies of derivation '/nix/store/cnsgpxhdffl66n7ldcp5hwl4jhnij8bm-python3-3.12.8-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ygc2pwzw169apdh91z8zind3x89q3caf-nix-shell-env.drv' failed to build
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.13, NixOS, 25.05 (Warbler), 25.05.20250215.46eadfb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `""`
 - nixpkgs: `/nix/store/b6z1rjjilw3pjncjxfz2ssc9df4v2sxf-source`

### Notify maintainers

@DerDennisOP
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/384037
