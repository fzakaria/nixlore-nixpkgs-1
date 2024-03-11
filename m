From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `libreoffice-qt` requires SAL_USE_VCLPLUGIN to be set to kf5 for KDE Plasma 6
Date: Mon, 11 Mar 2024 15:30:33 +0000
Message-ID: <295015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295015
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
With the release of KDE Plasma 6, `libreoffice-qt` no longer uses the Breeze theme from KDE but instead defaults to the default QT theme (which doesn't match up with the system at all and results in a really bad color clash when using dark themes). As I found [here](https://www.reddit.com/r/kde/comments/1b9k755/psa_how_to_reenable_libreoffice_integration_in/), setting `export SAL_USE_VCLPLUGIN=kf5` in the terminal and then running libreoffice from the same terminal session makes libreoffice use the Breeze theme again. This would be a temporary fix until Libreoffice updates to QT6.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable Plasma 6 and install `libreoffice-qt`
2. Launch libreoffice
3. Bug occurs

### Expected behavior
Libreoffice should be using the Breeze theme that KDE comes with, and when switching between dark and light mode, should also have its theme switched aswell.

### Screenshots
Without using the fix
![image](https://github.com/NixOS/nixpkgs/assets/7191115/081f1931-f842-4177-879d-09084b8ec94f)

After applying the fix
![image](https://github.com/NixOS/nixpkgs/assets/7191115/c550aea1-b388-481f-9dee-7d8c47aed6da)

### Additional context
Add any other context about the problem here.

### Notify maintainers
@raskin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.9, NixOS, 24.05 (Uakari), 24.05.20240310.73d699a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/s7bsyr7jjqask1p6afmsxyfzady49nmk-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295015
