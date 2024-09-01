From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: OVMF for riscv64
Date: Sun, 01 Sep 2024 17:57:15 +0000
Message-ID: <338864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338864
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `pkgsCross.riscv64.OVMF`

### Build log

```
error: assertion '((platformSpecific) ? "${cpuName}")' failed
       at /nix/store/ia1zpg1s63v6b3vin3n7bxxjgcs51s2r-source/pkgs/applications/virtualization/OVMF/default.nix:78:1:
           77|
           78| assert platformSpecific ? ${cpuName};
             | ^
           79| assert msVarsTemplate -> fdSize4MB;
```

### Additional context

Seems to be a regression introduced in #297475.

### Notify maintainers

@adamcstephens @RaitoBezarius @mjoerg 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.11 (Vicuna), 24.11.20240824.d0e1602`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.3`
 - nixpkgs: `/nix/store/ia1zpg1s63v6b3vin3n7bxxjgcs51s2r-source
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338864
