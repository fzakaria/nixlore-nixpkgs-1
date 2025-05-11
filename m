From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python`: `postFixup` hook setting `_PYTHON_HOST_PLATFORM` conflicts with Maturin cross-compilation.
Date: Sun, 11 May 2025 00:41:28 +0000
Message-ID: <406020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406020
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The `python` package's `postFixup` hook sets the `_PYTHON_HOST_PLATFORM` environment variable to stdenv's host platform.

https://github.com/NixOS/nixpkgs/blob/dda3dcd3fe03e991015e9a74b22d35950f264a54/pkgs/development/interpreters/python/cpython/default.nix#L704-L731

Maturin, a Rust → Python binding library, uses this variable to determine the Python wheel name and has it take precedence over a manually specified `--target` parameter when doing `maturin build`. This creates an issue where a compiled object for a specified target (e.g. `aarch64-darwin`) is packaged into a wheel for the stdenv host platform (e.g. `x86_64-linux`).

This was brought up on the Maturin GitHub repo, with a maintainer stating that the `python` Nix package shouldn't be setting this environment variable.

https://github.com/PyO3/maturin/discussions/2586#discussioncomment-13095109

This isn't an issue if cross-compilation is being done within a Nix derivation (i.e. Nix is the build system and determines the build + host platforms), but this creates a problem if cross-compilation is done with a Nix shell (e.g. inside `nix develop`). The current workaround is to unset the variable during the build command by doing `env --unset _PYTHON_HOST_PLATFORM maturin build --target {target platform}`.

### Steps to reproduce

1. Create a Nix dev shell (`flake.nix` or `shell.nix`) with Python on a Linux machine (to activate the `postFixup` hook).
2. Create a simple Maturin Rust project (source `maturin` through Nix or PyPI, either is fine).
3. Cross compile the package (e.g. `maturin build --target aarch64-unknown-linux-gnu` if on an `x86_64-linux` machine).

This creates a Python wheel named after the stdenv host platform (e.g. `x86_64-linux`) despite it having compiled contents for a different platform (e.g. `aarch64-linux`, `aarch64-darwin`).

https://github.com/PyO3/maturin/discussions/2586

### Expected behaviour

Unsure. It seems like `_PYTHON_HOST_PLATFORM` is needed for cross-compilation to work with Nix's cross-compilation but not non-Nix cross-compilation.

Maybe the `optionalString` condition for the `postFixup` hook should be `stdenv.buildPlatform != stdenv.hostPlatform`?

If we have to keep this in the Nix package, we'll probably need to update the Nixpkgs reference manual to mention this.

### Screenshots

N/A

### Relevant log output

N/A

### Additional context

`postFixup` hook was added in ~https://github.com/NixOS/nixpkgs/pull/338669~ https://github.com/NixOS/nixpkgs/pull/98915.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.14.5, NixOS, 25.05 (Warbler), 25.05pre796699.dda3dcd3fe03`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.3`
- channels(root): `"home-manager, nixos"`
- nixpkgs: `/nix/store/6p4fqwxsq9dcm40wc4q0g1gx46cslmb3-nixos/nixos`

### Notify maintainers

@lopsided98 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/406020
