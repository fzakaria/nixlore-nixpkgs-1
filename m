From: "ilsubyeega" <ilsubyeega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE applications are slow in Plasma
Date: Sun, 08 Dec 2024 05:59:36 +0000
Message-ID: <363068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363068
X-GitHub-Login: ilsubyeega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
I recently upgraded from NixOS 24.05 to 24.11 and performed a fresh install of Plasma 6. While using Plasma, I've observed that programs run noticeably slower compared to the GNOME environment.
The issue is significantly worse when it is on energy-saving mode, which takes an unusually long time.

After getting suggestions from Matrix, I'm opening issue about this, becuase it may be a way to speedup the startup/launch time.

This issue probably covers the following issues:
  - https://github.com/NixOS/nixpkgs/issues/126590
  - https://github.com/NixOS/nixpkgs/issues/21345 (I hope this may be re visitable, it has some proposals)

Thank you.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install NixOS 24.11 with each GNOME and KDE Plasma(6) system in virtual machine.
2. Add `strace, kdePackages.kcalc` package in configuration.nix on both system, Add `kdePackages.full` in plasma system.
3. Run following: `strace --summary --timestamps=unix,ms -o log kcalc & (sleep 20 && pkill kcalc)`
    - This runs `kcalc`, and then after 20s, kills `kcalc` process.
4. Compare the timestamp with first line and `memfd_create("wayland-shm", MFD_CLOEXEC|MFD_ALLOW_SEALING)` from log
    - I assume this is the time when windows are going to create and then rendered.

The benchmarks are following, which is the `kcalc` application's startup time:
- GNOME: 6.8s
- Plasma: 12.69s

## Expected behavior

The application startup may really fast. I believe this can be improved.

## Screenshots
If this require need more screenshots/videos, I'll add it.

Here is a comparison of running `zeditor` and `kcalc` in Performance mode. In Energy Saving Mode, the difference is dramatically worse.

https://github.com/user-attachments/assets/2c780eaf-a42b-4c46-a523-d1b39c107ad1

## Additional context
- When running in Performance, `kcalc` runs in about 5 seconds or less, but when running in Energy Saving mode, it takes more than 10 seconds.
- After discovering this delay, I enabled the memory cache. Since I had a lot of RAM, so I set the following options `vm.vfs_cache_pressure=1, vm.swappiness=1`, Although it's not fixed, it does make for a faster startup slightly.

- Each virtual machine has following spec: 1vCore, 4GB or RAM, 20GB qcow2 sata from host with nvme ssd.
- Reddit post: https://www.reddit.com/r/kde/comments/1h7xr5n/how_can_i_speed_up_of_launching_kdeqt_based/
- At first I thought full disk encryption may long startup, but I'm not using FDE anymore so this would be not a main issue.

## Metadata

1. host
```
sob@t14:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.1, NixOS, 24.11 (Vicuna), 24.11.20241203.b681065`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/w66xaybnxjf5zhxapxs3pd3zp7gxk9dw-source`
```
- Processor: `8 × Intel® Core™ i5-10210U CPU @ 1.60GHz`
- `RAM 50.2 GB`

2. GNOME vm
![image](https://github.com/user-attachments/assets/70cdc319-0867-4845-90d6-ac322a0dc3a0)

3. Plasma vm
![image](https://github.com/user-attachments/assets/a1bea8ea-313b-4603-9f6a-94961de1e363)

## Notify maintainers

Mentioning `plasma-workspace` maintainers: @ilya-fedin @K900 @LunNova @mjm @NickCao @SuperSandro2000 @ttuegel

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363068
