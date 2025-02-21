From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python312Packages.nicegui: pattern setuptools does not match
Date: Fri, 21 Feb 2025 12:38:54 +0000
Message-ID: <383920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383920
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When including python312Packages.nicegui, I get the error
```
error: builder for '/nix/store/iapscknypz8hjb3p74qa7wy5x77905l0-python3.12-nicegui-2.9.1.drv' failed with exit code 1;
       last 19 log lines:
...
       > Running phase: patchPhase
       > substituteStream() in derivation python3.12-nicegui-2.9.1: ERROR: pattern \"setuptools\>=30.3.0\,\<50\"\, doesn't match anything in file 'pyproject.toml'
       For full logs, run 'nix-store -l /nix/store/iapscknypz8hjb3p74qa7wy5x77905l0-python3.12-nicegui-2.9.1.drv'.
error: 1 dependencies of derivation '/nix/store/mb4a401r2xrnkd9faz77yksf11s0y8cl-python3-3.12.8-env.drv' failed to build
```
The error message is correct, since the code in nixpkgs is
```
  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail '"setuptools>=30.3.0,<50",' ""
  '';
```
while the interesting lines in the `pyproject.toml` are
```
[build-system]
requires = [
    "setuptools>=30.3.0",
    "poetry-core>=1.0.0"
]
build-backend = "poetry.core.masonry.api"
```
since a [commit](https://github.com/zauberzeug/nicegui/commit/1d0e5482030d41255c0bd72313dc82e276382b31), that removed the `<50`

### Steps to reproduce

shell.nix:
```
{ pkgs ? import <nixpkgs> {} }:
pkgs.mkShell {
    packages = with pkgs; [
      (python312.withPackages (python-pkgs: with python-pkgs; [
        nicegui
      ]))
    ];
  }
```
and run `nix-shell` while your update-channel is unstable

### Expected behaviour

The package is built.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I can create a merge request, but won't be able to in the next days.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.14, NixOS, 25.05 (Warbler), 25.05beta755230.73cf49b8ad83`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@fabaff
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
GitHub: https://github.com/NixOS/nixpkgs/issues/383920
