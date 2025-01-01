From: "jalaziz" <jalaziz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pre-commit leaking dependencies in PATH and PYTHONPATH
Date: Wed, 01 Jan 2025 05:06:38 +0000
Message-ID: <369860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369860
X-GitHub-Login: jalaziz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

In an attempt to fix an issue with running pre-commit meta hooks (#270805), #306444 was merged. Unfortunately, #306444 simply reverted a previous fix (#235123) that prevented pre-commit from clobbering `PYTHONPATH` and `PATH` in dev shells.

It appears that a previous attempt at fixing the problem (#251418) tried to fix things a bit more gracefully but ran into other issues.

The changes introduced in #306444 has resulted in a development shell that broke our CI workflows due to `python` now appearing in the path which overrides the system python. I realize development shells are controversial in general, but it seems like other packages may be running into issues based on post-merge comments in #306444.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Introduce a `flake.nix` file with a devShell `buildInput` that includes `pkgs.pre-commit`.
2. Run `nix develop`
3. Run `env` in the shell.

## Expected behavior

Installed pre-commit should not propagate it's dependencies to `PATH` or `PYTHONPATH` in a dev shell.

## Screenshots

## Additional context

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/nix/store/rr1allmsx88garhjfkfsj14z3d9qf8b6-source`

## Notify maintainers

@borisbabic

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369860
