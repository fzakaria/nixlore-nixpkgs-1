From: "ncaq" <ncaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: generic: if `$NIX_BUILD_SHELL` is not bash, setup failed by shopt
Date: Tue, 10 Jun 2025 05:14:49 +0000
Message-ID: <415487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415487
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I setting it for home-manager.
```nix
  # nix-shell use zsh.
  home.sessionVariables = {
    NIX_BUILD_SHELL = "${pkgs.zsh}/bin/zsh";
  };
```
I found nix-shell bug.
If `$NIX_BUILD_SHELL` is not bash,
nix-shell fail on simple run.

### Steps to reproduce
```console
~
2025-06-10T14:11:31 ❯ export NIX_BUILD_SHELL='/etc/profiles/per-user/ncaq/bin/zsh'

~
2025-06-10T14:11:39 ❯ nix-shell -p bash --run "echo hello"
/nix/store/nivcx63drxqzm6pic6vm2wbkxl368w83-stdenv-linux/setup:20: command not found: shopt
_nix_shell_clean_tmpdir: command not found: rm
```
`ncaq` is my username.

### Expected behaviour

nix-shell run to be work.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Maybe it is relation.
[mkShell broken when no nixpkgs flake or in NIX_PATH, and system's bash < 4.4 · Issue #155706 · NixOS/nixpkgs](https://github.com/NixOS/nixpkgs/issues/155706)

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2, NixOS, 25.05 (Warbler), 25.05.20250525.7c43f08`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.11, nixos-wsl"`
 - nixpkgs: `/nix/store/vj980b72z6zb0yg6v0a7nzc9rcww3jmn-source`
```
### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/415487
