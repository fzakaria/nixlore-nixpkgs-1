From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Laptop enters suspend even when in use
Date: Sun, 09 Jun 2024 01:28:05 +0000
Message-ID: <318397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318397
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
 Laptop enters suspend even when in use, about every 5 minutes. Whether media is playing or I'm using the keyboard/mouse does not appear to matter, it will still suspend.

### Steps To Reproduce
I do not know how to reproduce it. Heres my logind config:
```nix
services = {
  logind.extraConfig = ''
    HandlePowerKey=suspend-then-hibernate
    HandlePowerKeyLongPress=poweroff
    HandleLidSwitch=suspend-then-hibernate
    HandleLidSwitchExternalPower=suspend-then-hibernate
    HandleLidSwitchDocked=suspend-then-hibernate
    HoldoffTimeoutSec=5s
    IdleAction=suspend
    IdleActionSec=300s
  '';
};
systemd = {
  sleep.extraConfig = "HibernateDelaySec=1h";
};
```
I also have thermald and powerManagement enabled.

### Expected behavior
Laptop does not suspend when used, and will only suspend after being idle for x time.

### Screenshots
N/A

### Additional context
Framework 13 AMD 7040 series.
The suspensions appear to happen every 5 minutes which would align with the IdleActionSec of 300s (5 minutes) but I'm using the system, like watching videos or whatever and it will still proceed to suspend.

In trying to test battery saving methods, I did run powertop (calibrate and autotune) and I noticed this issue after the fact but I believe powertop settings don't stay across boots so I don't think that caused it? DPMS does not seem to have any effect.

Already tried asking around in 2 Discord servers and on Reddit, along with many searches but haven't had any luck.

### Notify maintainers
Not sure who to notify.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.2-zen1, NixOS, 24.05 (Uakari), 24.05.20240605.0b8e7a1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/axfhzzkixwwdmxlrma7k8f65214acvml-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318397
