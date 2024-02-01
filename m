From: "GiulioCocconi" <GiulioCocconi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `ldconfig` doesn't work
Date: Thu, 01 Feb 2024 21:26:45 +0000
Message-ID: <285642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285642
X-GitHub-Login: GiulioCocconi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`ldconfig` tries to write in a nix store directory, (`glibc/etc/ld.so.cache`), which is read-only, in order to build a cache.

### Steps To Reproduce
Steps to reproduce the behavior:
1.  Try to run `ldconfig`

### Additional context
Reading the manual I figured out that you can use `-C path` in order to specify a path that is actually writable.

### Notify maintainers

@edolstra (?)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.2-zen1, NixOS, 24.05 (Uakari), 24.05.20240129.97b17f3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/cspbzpnll2sxb1g4qb331ycbyzbjcahb-5gc4ncnkzcgma8fl1qabm8v9kj7w68gl-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285642
