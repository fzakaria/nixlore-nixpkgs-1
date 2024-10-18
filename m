From: "bn-c" <bn-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ida-free
Date: Fri, 18 Oct 2024 02:18:58 +0000
Message-ID: <349439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349439
X-GitHub-Login: bn-c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. add package to user.packages
2. Hash mismatch on icon_free drv when rebuilding

### Build log
```
error: hash mismatch in fixed-output derivation '/nix/store/3125f6qlr4v5aa7pnza0ampakqvyyr3a-icon_free.png.drv':
         specified: sha256-widkv2VGh+eOauUK/6Sz/e2auCNFAsc8n9z0fdrSnW0=
            got:    sha256-7v4jBeJYxeLMMZcKPfteLM6gkns/eE1Q0jChZaMSpas=
error: 1 dependencies of derivation '/nix/store/swrsmmhpy4ikf5x5cbv8s3gq3m52d2s4-ida-free-8.4.240320.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cwrs35r4anvxva70hbjgax4mldvcza7c-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0m11gbdj0h21rs5ljjbh0prddfp960sc-home-manager-generation.drv' failed to build
```

### Additional context
This seems to be an easy fix, possibly the source url changed out the png file. Thus hash need to be updated

### Notify maintainers

@msanft 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 nix-shell -p nix-info --run "nix-info -m"                                                                                 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.56, NixOS, 24.05 (Uakari), 24.05.20241014.c0b1da3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/wdk3xa0vwx7swjdl1samf1bccvyyzfc1-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349439
