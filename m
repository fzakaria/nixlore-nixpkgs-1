From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.mingwW64.python3
Date: Thu, 24 Oct 2024 19:39:18 +0000
Message-ID: <351007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351007
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build "nixpkgs#pkgsCross.mingwW64.python3` -- this builds Python 3.12.6 at the time of submission
2. `nix build "nixpkgs#pkgsCross.mingwW64.python311` -- this builds Python 3.11.10 at the time of submission

### Build log
```
<other output>
       > patching file configure.ac
       > Hunk #1 succeeded at 940 (offset 4 lines).
       > applying patch /nix/store/vjpajc2ww5m4yypsh9yrb0im83jw01cx-mingw-python-patches/*.patch
       > /nix/store/3qg526kqkpzgd2ggaj6knzwzxsiyhck9-stdenv-linux/setup: line 1361: /nix/store/vjpajc2ww5m4yypsh9yrb0im83jw01cx-mingw-python-patches/*.patch: No such file or directory

```
### Additional context

This stems from the package trying to do shell expansion in a Nix array:
-  in [
-    "${mingw-patch}/*.patch"
-  ]);

### Notify maintainers

The whole Python team?

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 24.11 (Vicuna), 24.11.20241020.1997e4a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/dyzl40h25l04565n90psbhzgnc5vp2xr-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351007
