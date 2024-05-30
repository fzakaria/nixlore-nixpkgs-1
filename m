From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `citrix_workspace`: only `citrix-setlog` is in PATH
Date: Thu, 30 May 2024 11:19:19 +0000
Message-ID: <315861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315861
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running:
```bash
NIXPKGS_ALLOW_UNFREE=1 nix-shell -p citrix_workspace
```
Only `citrix-setlog` is added to PATH.

![image](https://github.com/NixOS/nixpkgs/assets/78746991/b17de7f1-518e-4606-bada-cf40a936a59a)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Download and add  `linuxx64-24.2.0.65.tar.gz` to nix store as explained in the derivation.
2. `NIXPKGS_ALLOW_UNFREE=1 nix-shell -p citrix_workspace`
3. Observe no way to launch citrix workspace since Desktop entry is missing and there is no citrix_workspaces binary on PATH.

### Expected behavior
`citrix-workspace` binary added to PATH or a new Desktop file added.

If I install `citrix_workspace` using system config I can access `Citrix Workspaces` desktop file. But not when I temporarily install it using `nix-shell -p`.


### Notify maintainers
@michaeladler


### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.2, NixOS, 24.11 (Vicuña), 24.11.20240527.9ca3f64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/b2xy0gk6sd3fc8zamarfzach5f3wpkvi-source
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315861
