From: "FraGag" <FraGag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vscode-extensions.vadimcn.vscode-lldb
Date: Sun, 09 Feb 2025 22:32:35 +0000
Message-ID: <380743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380743
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

```
git checkout b2243f41e860ac85c0b446eadc6930359b294e79
nix-build . -A vscode-extensions.vadimcn.vscode-lldb
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/287335840

### Relevant log output

```console
ERROR: noBrokenSymlinks: the symlink /nix/store/72rpvpr77p7j23c5hkxai3cv3hkhvmzm-lldb-14.0.6-lib/lib/python3.12/site-packages/lldb/lldb-argdumper points to a missing target /nix/store/72rpvpr77p7j23c5hkxai3cv3hkhvmzm-lldb-14.0.6-lib/bin/lldb-argdumper
ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
```

### Additional context

This is basically the same issue as https://github.com/NixOS/nixpkgs/issues/380196, however it comes from a private dependency of `vscode-extensions.vadimcn.vscode-lldb`, so it needs a distinct fix.

The derivation for the extension itself is not building the latest version (1.10.0 instead of 1.11.3). The [extension's changelog](https://github.com/vadimcn/codelldb/blob/master/CHANGELOG.md) says that since 1.11.0, it uses stock LLDB instead of its own fork, so we could update the extension and make it use the standard LLDB from nixpkgs. This requires https://github.com/NixOS/nixpkgs/issues/380196 be fixed first, though.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05.20250129.9d3ae80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(francis): `""`
 - nixpkgs: `/nix/store/pgg4vm83q0kr4hxzcwhdgdiv2yfnh3dw-source`

### Notify maintainers

This package currently has no maintainers.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380743
