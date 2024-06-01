From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bCacheFS as root that worked (and continues to work) on 23.11 fails on 24.05
Date: Sat, 01 Jun 2024 11:19:31 +0000
Message-ID: <316396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316396
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
https://gitea.krutonium.ca/Krutonium/NixOS/src/commit/8943c3814582f48318142712da56384057d6dec0/devices/uMsiLaptop-hw.nix#L17-L26

On 23.11 this worked just fine, the system (admittedly slowly) mounted the bCacheFS root filesystem and successfully booted. On 24.05, the system fails to mount the filesystem and then kernel panics. The filesystem is a 2 disk filesystem, one ssd and one hdd, with compression enabled.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a Multi Disk bCacheFS and use it as root partition on 23.11, Mounted by UUID
2. Upgrade to 24.05

### Expected behavior
The system should boot as normal.

### Screenshots
![20240601_072214](https://github.com/NixOS/nixpkgs/assets/3945538/968d4e32-0e90-4954-901c-692218f81dbd)
![20240601_072038](https://github.com/NixOS/nixpkgs/assets/3945538/50551703-a917-42b4-adde-00361f89d29f)
![20240601_072118](https://github.com/NixOS/nixpkgs/assets/3945538/bb9d7014-0280-4f63-810a-46267ba9aed2)
![20240601_072144](https://github.com/NixOS/nixpkgs/assets/3945538/a75a046d-bc9f-4089-a45b-ea74855612a1)

### Additional context
I am using a 2 disk filesystem with the goal of having lots of fast storage. It's working fine, albeit with high memory usage, but after the upgrade it seems to fail to boot.

### Notify maintainers

I don't honestly know who to notify here.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
✔ >>  nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.2, NixOS, 23.11 (Tapir), 23.11.20240525.9d29cd2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/f6lbic2a83c51ygb2czksw9gv8x6w5wg-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316396
