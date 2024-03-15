From: "DavidPD" <DavidPD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma 6: First application launched from task manager after rebuild crashes
Date: Fri, 15 Mar 2024 03:07:57 +0000
Message-ID: <296051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296051
X-GitHub-Login: DavidPD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've tried updating a flake-based config a couple times this week and after updating every time I rebuild the plasma 6 task manager breaks. Sometimes icons disappear (see screenshot) and even when things look fine every single time the first application I click on causes my desktop background to go black for a few seconds followed by an error report. Then when I click the app again it launches. Reverting flake.lock and rebuilding the older version fixes the issue.

I'm not 100% positive but I think something internal to plasma is probably what's crashing, not the app I'm trying to launch.

Current **broken** nixpkgs revision: 0ad13a6833440b8e238947e47bea7f11071dc2b2

Previous working nixpkgs revision: 1536926ef5621b09bba54035ae2bb6d806d72ac8

I am currently _very_ new to NixOS so it's possible I'm doing something incredibly wrong.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start with a working system using a flake and plasma 6 around the working revision above
2. do a `nix flake update` and note a new nixpkgs revision in flake.lock
3. rebuild and reboot to ensure all the new packages are installed and working
4. rebuild again without making any changes and then try to launch an application from the plasma 6 task manager (Dolphin, for example)

### Expected behavior
The chosen application should launch without errors.

### Screenshots
Task manager icons broken:
![image](https://github.com/NixOS/nixpkgs/assets/1680680/dc2001fa-04b9-4db1-abaa-1df4e71d513d)
Error received when clicking on the broken icon:
![image](https://github.com/NixOS/nixpkgs/assets/1680680/283c3382-ec8d-4bb8-8e56-955fa213fc49)

### Additional context

The only messages from nix-rebuild other than git tree/lock file warnings are:
```
activating the configuration...
setting up /etc...
reloading user units for david...
restarting sysinit-reactivation.target
```
If the icons don't appear broken then when clicking to try and launch an app after a rebuild I get a crash handler with a massive crash log. This happens on every rebuild even if nothing else has changed regardless of whether I reboot the system before rebuilding.
Crash log is too big for the issue :confused:

This _is_ the first time I've tried updating a flake or plasma 6 so I wonder if some kind of path to the store is getting messed up? Before moving to flakes I was able to update once I think without an issue but I was still on Plasma 5. This install is only a few weeks old though.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6, NixOS, 24.05 (Uakari), 24.05.20240312.0ad13a6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/k5l01g2zwhysjyl5zjvg5zxnj0lyxpp1-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296051
