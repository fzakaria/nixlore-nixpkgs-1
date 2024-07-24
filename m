From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: thunar: missing dependency on exo-open
Date: Wed, 24 Jul 2024 15:37:20 +0000
Message-ID: <329688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329688
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Missing dependency on `exo-open` breaks "Open Terminal Here" functionality

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable [`thunar`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/thunar.nix) without `exo-open` in `$PATH`
2. Observe that right clicking and selecting "Open Terminal Here" is broken

### Expected behavior
Package should handle `exo-open` so users don't have to manually install `exo`

### Additional context
- Possible to fix by wrapping `exo`
- `exo-open` lines occur in [`thunar-file.c`](https://gitlab.xfce.org/xfce/thunar/-/blob/master/thunar/thunar-file.c) and [`uca.xml.in`](https://gitlab.xfce.org/xfce/thunar/-/blob/master/plugins/thunar-uca/uca.xml.in)

### Notify maintainers

@bobby285271 @romildo @muscaln

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.11 (Vicuna), 24.11.20240719.1d9c2c9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/l6spwdi1xs20q24fqfi3xwxx0d2x9q2m-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329688
