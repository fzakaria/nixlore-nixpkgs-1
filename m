From: "tiecia" <tiecia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefoxpwa: NixOS cannot run dynamically linked executables intended for generic linux environments out of the box
Date: Tue, 23 Apr 2024 03:43:57 +0000
Message-ID: <306167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306167
X-GitHub-Login: tiecia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running a progressive web app installed by the firefoxpwa package it immediately crashes. I tried on Microsoft Teams, Notion, YouTube, and Google Messages PWAs. All of which work fine on my Windows and Linux Mint machines.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install firefoxpwa as described here https://search.nixos.org/packages?channel=unstable&show=firefoxpwa&from=0&size=50&sort=relevance&type=packages&query=firefoxpwa
2. Install a PWA from within the browser extension.
3. Launch the web application, for me it shows in the Plasma task manager briefly and immediately disappears.

### Expected behavior
The PWA is expected to launch normally.

### Screenshots
None, can't really get any since it happens so fast.

### Additional context
I followed the Obtaining Extension Logs guide here https://pwasforfirefox.filips.si/help/troubleshooting/#obtaining-extension-logs and got the following error in `firefoxpwa-stderr.log`.

```
03:22:28 [INFO] Launching the web app
Could not start dynamically linked executable: /home/tiec/.local/share/firefoxpwa/runtime/firefox
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
03:22:34 [INFO] Launching the web app
Could not start dynamically linked executable: /home/tiec/.local/share/firefoxpwa/runtime/firefox
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```

### Notify maintainers
@camillemndn
@pasqui23

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 24.05 (Uakari), 24.05.20240419.5c24cf2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/v4pcs3nzx54m5bmxd39win0rgl2d2hbx-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306167
