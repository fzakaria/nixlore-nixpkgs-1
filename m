From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS does not boot with systemd 256 and linux 5.4
Date: Mon, 19 Aug 2024 08:40:58 +0000
Message-ID: <335764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335764
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is mostly for information purposes.

On `nixos-unstable` after systemd update to 256 (`2024-07-28`) changing `boot.kernelPackages` to any variation using linux 5.4 will result in not being able to boot into your system after reboot.
Similarly updating `nixos-unstable` past systemd 256 update while using linux 5.4 (that may have some problems even before rebooting).

All systemd units during stage 2 would not start with error - "Argument list too long":
```text
[    3.253550] systemd[1]: systemd-modules-load.service: Failed to spawn executor: Argument list too long
[    3.255119] systemd[1]: systemd-modules-load.service: Failed to spawn 'start' task: Argument list too long
[    3.256749] systemd[1]: systemd-modules-load.service: Failed with result 'resources'.
```

Upstream systemd issue:
https://github.com/systemd/systemd/issues/33613
Unmerged PR that may have a potential fix:
https://github.com/systemd/systemd/pull/34005

---

Ways to resolve it, in case you are affected and cannot boot:
- Reboot again and on bootloader menu choose previous generation, boot with it and change `boot.kernelPackages` back to version other than linux 5.4.
- If booting with previous generation does not work, boot with nixos installation iso and change `boot.kernelPackages` that way.

If you need to use older kernel - any version other than 5.4 should not be affected: 4.19, 5.10, etc.
If you need to use linux 5.4 specifically, the easiest way to do it would be to switch to `nixos-24.05` instead of `nixos-unstable` (as `nixos-24.05` still uses systemd 255).

NixOS tests on hydra indicating the problem:
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.kernel-generic.linux_5_4.x86_64-linux
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.kernel-generic.linux_rt_5_4.x86_64-linux
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.kernel-generic.linux_5_4_hardened.x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335764
