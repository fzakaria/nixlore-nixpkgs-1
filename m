From: "HurricanePootis" <HurricanePootis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE PartitionManager SMART reporting does not work
Date: Tue, 16 Jul 2024 05:09:49 +0000
Message-ID: <327561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327561
X-GitHub-Login: HurricanePootis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Whenever launching `kdePackages.partitionmanager` from the terminal, the following errors are outputed on the unstable channel for every storage/swap device:
```
"Device found: Samsung SSD 980 500GB"
smartctl initialization failed for  "/dev/nvme0n1" :  No such file or directory
error during smart output parsing for  "/dev/nvme0n1" :  No such file or directory
"Device found: WDC WD30EZRZ-22Z5HB0"
smartctl initialization failed for  "/dev/sda" :  No such file or directory
error during smart output parsing for  "/dev/sda" :  No such file or directory
"Device found: ST3000DM008-2DM166"
smartctl initialization failed for  "/dev/sdb" :  No such file or directory
error during smart output parsing for  "/dev/sdb" :  No such file or directory
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `kdePackages.partitionmanager`
2. Run the program
3. Try to view SMART report in the GUI

### Expected behavior
For the program to be able to use smartctl to provide a report as intended.

### Additional context
Running `smartctl` by itself without `sudo` gives the following error:
```
Smartctl open device: /dev/sdc failed: Permission denied
```
May be related or not?

### Notify maintainers
@peterhoeg @oxalica

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
[hurricane@TheCloutPCNix:~/nixpkgs/pkgs/applications/kde/partitionmanager]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.9, NixOS, 24.11 (Vicuna), 24.11pre652902.693bc46d169f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327561
