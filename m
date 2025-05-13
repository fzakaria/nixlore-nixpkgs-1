From: "toastedcrumpets" <toastedcrumpets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python312Packages.alive_progress: LICENSE file causing collisions
Date: Tue, 13 May 2025 09:23:34 +0000
Message-ID: <406719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406719
X-GitHub-Login: toastedcrumpets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

This package places its LICENSE file at the root, rather than in site-packages. This causes collisions when installed with other packages that do the same (e.g. python312Packages.about_time).

### Steps to reproduce

This shell.nix reproduces the error.
```
{ pkgs ? import <nixpkgs> {} }:
pkgs.mkShell {
  nativeBuildInputs = with pkgs; [
    (pkgs.python3.withPackages (ps: with ps; [
      about-time
      alive-progress
    ]))
  ];
}```
### Expected behaviour

The LICENSE file should be installed in site-packages with the package itself.

### Screenshots

_No response_

### Relevant log output
```console
this derivation will be built:
  /nix/store/z5n7dfiysw5jdp7n1byh25d7wlisnjzm-python3-3.12.8-env.drv
building '/nix/store/z5n7dfiysw5jdp7n1byh25d7wlisnjzm-python3-3.12.8-env.drv'...
error: collision between `/nix/store/05pqqcf8hj946yv8m6hl2inhf7s0ddxf-python3.12-alive-progress-3.1.5/LICENSE' and `/nix/store/24s7c7ryx8hdb548k09pss2pb5c18h7i-python3.12-about-time-4.2.1/LICENSE'
```
### Additional context

I've left a duplicate bug report against the about_time package here #406718

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.89, NixOS, 24.11 (Vicuna), 24.11.20250506.1d3aeb5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/lzml2qh553njgdalw5cbbc208vwachr6-source`

### Notify maintainers

@thiagokokada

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
GitHub: https://github.com/NixOS/nixpkgs/issues/406719
