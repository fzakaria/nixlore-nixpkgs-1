From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Duplicate pinentryPackage in Plasma6 and XServer in f471be9 in `nixos-unstable-small`
Date: Mon, 18 Mar 2024 02:48:54 +0000
Message-ID: <296797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296797
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Similar issue as #296390, except now it's with xserver.nix and plasma6.nix. I noticed it was still present on nixos-unstable-small @ https://github.com/NixOS/nixpkgs/commit/f471be9644f3ab2f3cb868de1787ab70a537b0e7. Also I don't have any pinentry defined in my flake
```
       error: The option `programs.gnupg.agent.pinentryPackage' is defined multiple times while it's expected to be unique.

       Definition values:
       - In `/nix/store/xb5p9kg3gy00q7c8s638jf15j6qqj473-source/nixos/modules/services/desktop-managers/plasma6.nix': <derivation pinentry-qt-1.2.1>
       - In `/nix/store/xb5p9kg3gy00q7c8s638jf15j6qqj473-source/nixos/modules/services/x11/xserver.nix': <derivation pinentry-gnome3-1.2.1>
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Update to nixos-unstable to f471be9
2. Enable Plasma 6

### Expected behavior
KDE Plasma 6 should compile with no config conflicts

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0, NixOS, 24.05 (Uakari), 24.05.20240315.2bcf18c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/y2k721a8jamdqxqbilyk6ds6374ljcgr-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296797
