From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `boot.kernel.sysctl` not working in LXC containers
Date: Fri, 16 Feb 2024 01:35:24 +0000
Message-ID: <289174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289174
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`boot.kernel.sysctl` not working in lxc containers. But sysctl command works fine and /proc/sys/ is writable.

This nix option seems to finally take effect via `systemd-sysctl`. And the `systemd-sysctl.services` look like this:
```
#  SPDX-License-Identifier: LGPL-2.1-or-later
#
#  This file is part of systemd.
#
#  systemd is free software; you can redistribute it and/or modify it
#  under the terms of the GNU Lesser General Public License as published by
#  the Free Software Foundation; either version 2.1 of the License, or
#  (at your option) any later version.

[Unit]
Description=Apply Kernel Variables
Documentation=man:systemd-sysctl.service(8) man:sysctl.d(5)
DefaultDependencies=no
Conflicts=shutdown.target
After=systemd-modules-load.service
Before=sysinit.target shutdown.target
ConditionPathIsReadWrite=/proc/sys/net/

[Service]
Type=oneshot
RemainAfterExit=yes
ExecStart=/nix/store/m0nicpa4d724rljadlmw1m3qv0ja4syy-systemd-255.2/lib/systemd/systemd-sysctl
TimeoutSec=90s
ImportCredential=sysctl.*
```
This looks fine, So I tried to manually run the command in `ExecStart`, **and it takes effect**!

But this looks even weirder.
Through `systemctl status systemd-sysctl.services`, I got:
```
● systemd-sysctl.service - Apply Kernel Variables
     Loaded: loaded (/etc/systemd/system/systemd-sysctl.service; enabled; preset: enabled)
    Drop-In: /nix/store/nv6npi2ya52zg6wqa7mxbq3f3ld3gwck-system-units/systemd-sysctl.service.d
             └─overrides.conf
             /run/systemd/system/systemd-sysctl.service.d
             └─zzz-lxc-override.conf
     Active: active (exited) since Fri 2024-02-16 00:51:42 UTC; 19min ago
       Docs: man:systemd-sysctl.service(8)
             man:sysctl.d(5)
    Process: 625 ExecStart=/lib/systemd/systemd-sysctl (code=exited, status=0/SUCCESS)
   Main PID: 625 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
        CPU: 4ms

Feb 16 00:51:42 router systemd[1]: Starting Apply Kernel Variables...
Feb 16 00:51:42 router systemd[1]: Finished Apply Kernel Variables.
```
There is an unusual `zzz-lxc-override.conf`. It looks like this:
```
root@system ~# cat /run/systemd/system/systemd-sysctl.service.d/zzz-lxc-override.conf
[Service]
ExecStart=
ExecStart=-/lib/systemd/systemd-sysctl
root@system ~# 
```
Obviously, there is not `/lib/systemd/systemd-sysctl` is NixOS. So `systemd-sysctl` won't run at all.
I looked it up on the internet and found out it's from distrobuilder:
https://github.com/lxc/distrobuilder/blob/main/distrobuilder/lxc.generator#L146

So maybe we should just patch it?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a privilege container with NixOS in it.
2. Add something to `boot.kernel.sysctl` and rebuild the system
3. Reboot, and there is no effect

### Expected behavior
`systemd-sysctl` should run and takes effect.

### Notify maintainers

@NixOS/lxc

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.11-8-pve, NixOS, 24.05 (Uakari), 24.05.20240211.f9d39fb`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11.4166.20f65b86b648"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289174
