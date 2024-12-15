From: "mevatron" <mevatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Powerdevil Crashes with Segmentation Fault and Fails to Restart Due to Timeout on NixOS
Date: Sun, 15 Dec 2024 20:30:57 +0000
Message-ID: <365433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365433
X-GitHub-Login: mevatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
[powerdevil-crash.txt](https://github.com/user-attachments/files/18141960/powerdevil-crash.txt)

Powerdevil crashes with a segmentation fault (SIGSEGV) during startup, as indicated by the KCrash logs. The service attempts to restart repeatedly but fails with a timeout error. This issue occurs on a NixOS `24.11.20241213.314e12b (Vicuna)` environment with Plasma 5.27.11. It appears to happen after a reboot, and after suspend it shows a blank screen and sometimes will not seem to recover like it does with a reboot.

Has anyone else started seeing something similar recently?

I'll be happy to provide more info if it is helpful!

**UPDATE:**
I disabled power-management with:
```
powerManagement.enable = false;
```
That seems to have disabled powerdevil and thus its crash-dump cycles. However, I still get the blank screen + cursor after suspend, which may be a different issue related to the nvidia driver upgrade? :thinking:

## Steps To Reproduce

After reboot it takes a while to show the desktop, I am guessing it is due to the powerdevil service timing out multiple times. After suspend, it appears to behave worse as I get a black background with the mouse cursor and none of the rest of the desktop displayed.

## Expected behavior

KDE rebooted and resumed after suspend properly on NixOS 24.05.

## Additional context

May be similar to this [Arch issue](https://bbs.archlinux.org/viewtopic.php?id=292028)?

This seems to have gotten worse after upgrading to the latest Nvidia driver:
```
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 565.77                 Driver Version: 565.77         CUDA Version: 12.7     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce RTX 3090        Off |   00000000:09:00.0  On |                  N/A |
|  0%   50C    P8             36W /  370W |     566MiB /  24576MiB |      0%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+
```
## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.64, NixOS, 24.11 (Vicuna), 24.11.20241213.314e12b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/0xbni69flk8380w0apw4h640n37wn1i9-source`
```
## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365433
