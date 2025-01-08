From: "lylythechosenone" <lylythechosenone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: manim cannot be built on darwin
Date: Wed, 08 Jan 2025 05:00:42 +0000
Message-ID: <372032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372032
X-GitHub-Login: lylythechosenone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
Despite being marked as supported on darwin, `python*Packages.manim` does not build. There are two main causes, as far as I can tell:
1. `moderngl` is marked as unsupported on darwin (#372030)
2. `msgspec` fails to build: `msgspec/_core.c:2148:7: error: use of undeclared identifier '_Py_IMMORTAL_REFCNT'`

## Steps To Reproduce

Steps to reproduce the behavior:
`nix build nixpkgs#python3Packages.manim`

## Expected behavior
`manim`'s build succeeds

## Additional context
`manim` appears to have no maintainer, which is problematic.

## Metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/v7xk0k2i7hpimrp6cgs1rh8iijdffb54-source`
 ```

## Notify maintainers
@fabaff (from msgspec)

—-

Note for maintainers: Please tag this issue in your PR.

—-

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372032
