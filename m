From: "jrbp" <jrbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python312Packages.pykeepass missing runtime dependency (github tag issue upstream?)
Date: Mon, 22 Jul 2024 22:13:13 +0000
Message-ID: <329259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329259
X-GitHub-Login: jrbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The installed version crashes with `ModuleNotFoundError: No module named 'pkg_resources'` (e.g. when loaded by keepmenu). The issue of setuptools not being installed as a runtime dependency is actually fixed upstream, however there seems to be is an issue with the v4.1.0 release tag on that repo causing fetchfromgit to not obtain the right version. I opened an issue https://github.com/libkeepass/pykeepass/issues/398 there to let them know. OTOH it does seem that the version currently tagged v4.0.8 may be the one we want for now anyway?

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p "python312.withPackages (ps: [ps.pykeepass])"`
2. `python -c "import pykeepass"`

### Expected behavior
import without errors

### Notify maintainers

@dotlambda

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.11 (Vicuna), 24.11.20240719.1d9c2c9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/l6spwdi1xs20q24fqfi3xwxx0d2x9q2m-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329259
