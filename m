From: "Echaleon" <Echaleon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-upgrade.service and nixos-rebuild-switch-configuration.service (system.autoUpgrade) hang and do not exit
Date: Tue, 08 Oct 2024 17:15:24 +0000
Message-ID: <347315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347315
X-GitHub-Login: Echaleon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On all three of my flake enabled systems, which are all running almost identical configs, I frequently log into the systems in the morning and run `systemctl status` to see both nixos-upgrade.service and nixos-rebuild-switch-to-configuration.service hung, and there is no related log output beyond the minute or two after they started. It only seems to hang and when it actually updates an input and has to change something.

Killing the upgrade with `systemctl stop nixos-upgrade.service` clears the hung services, and doing a rebuild immediately after works with no issues. It's never seem to hung when an update is done manually and inputs changed with `nixos-rebuild switch --recreate-lock-file --commit-lock-file --flake /etc/nixos`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set system.autoUpgrade to enabled
2. Wait for there to be an actual update.

### Expected behavior
The system is updated fully and the services are no longer running.

### Additional context
Snippet of relevant `systemctl status` output:
```
           | |─nixos-rebuild-switch-to-configuration.service
           │ │ ├─3465 /nix/store/5ydyzdwlar4ssmhfjg154dy2s2bbyhj3-perl-5.38.2/bin/perl /nix/store/y50rs1ba163w064irdd55gnf25cm4xaw-nixos-system-hyperion-24.05.20241006.ecbc1ca/bin/switch-to-configuration switch
           │ │ └─3667 /nix/store/nswmyag3qi9ars0mxw5lp8zm0wv5zxld-systemd-255.9/bin/systemctl start -- basic.target cryptsetup.target getty.target local-fs.target machines.target multi-user.target network-online.target paths.target remote-fs.target slices.target sockets.target swap.target sysinit.target timers.target zfs-import.target zfs.target
           │ ├─nixos-upgrade.service
           │ │ ├─3281 /nix/store/516kai7nl5dxr792c0nzq0jp8m4zvxpi-bash-5.2p32/bin/bash /nix/store/gr8i06n09q7p5x58vfdiq3wx1x0lpkq6-unit-script-nixos-upgrade-start/bin/nixos-upgrade-start
           │ │ ├─3418 /nix/store/516kai7nl5dxr792c0nzq0jp8m4zvxpi-bash-5.2p32/bin/bash /nix/store/sdg1fzgzwikr36p2zd36vfqmh281h1hl-nixos-rebuild/bin/nixos-rebuild switch --recreate-lock-file --commit-lock-file --flake /etc/nixos
           │ │ └─3464 systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER= --collect --no-ask-password --pipe --quiet --same-dir --service-type=exec --unit=nixos-rebuild-switch-to-configuration --wait /nix/store/y50rs1ba163w064irdd55gnf25cm4xaw-nixos-system-hyperion-24.05.20241006.ecbc1ca/bin/switch-to-configuration switch
```

Relevant logs output:
```
Oct 08 05:00:04 argent systemd[1]: Started Logrotate Service.
Oct 08 05:00:04 argent systemd[1]: Starting NixOS Upgrade...
Oct 08 05:00:04 argent systemd[1]: Starting Sanoid snapshot service...
Oct 08 05:00:04 argent systemd[1]: logrotate.service: Deactivated successfully.
Oct 08 05:01:30 argent nixos-upgrade-start[10615]: [60B blob data]
Oct 08 05:01:30 argent nixos-upgrade-start[10615]: • Updated input 'nixpkgs-unstable':
Oct 08 05:01:30 argent nixos-upgrade-start[10615]:     'github:NixOS/nixpkgs/bc947f541ae55e999ffdb4013441347d83b00feb' (2024-10-04)
Oct 08 05:01:30 argent nixos-upgrade-start[10615]:   → 'github:NixOS/nixpkgs/c31898adf5a8ed202ce5bea9f347b1c6871f32d1' (2024-10-06)
Oct 08 05:01:30 argent nixos-upgrade-start[10615]: [82B blob data]
Oct 08 05:01:44 argent systemd[1]: Starting /nix/store/mr63za5vkxj0yip6wj3j9lya2frdm3zc-coreutils-9.5/bin/true...
Oct 08 05:01:44 argent systemd[1]: nixos-rebuild-switch-to-configuration.service: Deactivated successfully.
Oct 08 05:01:44 argent systemd[1]: Started /nix/store/mr63za5vkxj0yip6wj3j9lya2frdm3zc-coreutils-9.5/bin/true.
Oct 08 05:01:44 argent systemd[1]: Starting /nix/store/8rc6psklxgqqryy4ivb6k3mwf16d08b4-nixos-system-argent-24.05.20241006.ecbc1ca/bin/switch-to-configuration boot...
Oct 08 05:01:44 argent systemd[1]: Started /nix/store/8rc6psklxgqqryy4ivb6k3mwf16d08b4-nixos-system-argent-24.05.20241006.ecbc1ca/bin/switch-to-configuration boot.
Oct 08 05:01:45 argent nixos-upgrade-start[11001]: updating GRUB 2 menu...
Oct 08 05:01:45 argent nixos-upgrade-start[11085]: updating GRUB 2 menu...
Oct 08 05:01:46 argent systemd[1]: nixos-rebuild-switch-to-configuration.service: Deactivated successfully.
Oct 08 05:01:46 argent systemd[1]: nixos-rebuild-switch-to-configuration.service: Consumed 1.463s CPU time, 2.2M memory peak, 0B memory swap peak, read 56.0K from disk, written 0B to disk, no IP traffic.
Oct 08 05:01:47 argent nixos-upgrade-start[11181]: [8B blob data]
Oct 08 05:01:47 argent nixos-upgrade-start[11177]: building the system configuration...
Oct 08 05:01:49 argent systemd[1]: Starting /nix/store/mr63za5vkxj0yip6wj3j9lya2frdm3zc-coreutils-9.5/bin/true...
Oct 08 05:01:49 argent systemd[1]: Started /nix/store/mr63za5vkxj0yip6wj3j9lya2frdm3zc-coreutils-9.5/bin/true.
Oct 08 05:01:49 argent systemd[1]: nixos-rebuild-switch-to-configuration.service: Deactivated successfully.
Oct 08 05:01:49 argent systemd[1]: Starting /nix/store/8rc6psklxgqqryy4ivb6k3mwf16d08b4-nixos-system-argent-24.05.20241006.ecbc1ca/bin/switch-to-configuration switch...
Oct 08 05:01:49 argent systemd[1]: Started /nix/store/8rc6psklxgqqryy4ivb6k3mwf16d08b4-nixos-system-argent-24.05.20241006.ecbc1ca/bin/switch-to-configuration switch.
Oct 08 05:01:49 argent nixos-upgrade-start[11208]: [8B blob data]
Oct 08 05:01:49 argent nixos-upgrade-start[11229]: updating GRUB 2 menu...
Oct 08 05:01:50 argent nixos-upgrade-start[11319]: updating GRUB 2 menu...
Oct 08 05:01:51 argent nixos[11227]: switching to system configuration /nix/store/8rc6psklxgqqryy4ivb6k3mwf16d08b4-nixos-system-argent-24.05.20241006.ecbc1ca
Oct 08 05:01:51 argent systemd[1]: Stopped target Local File Systems.
Oct 08 05:01:51 argent systemd[1]: Stopped target Remote File Systems.
Oct 08 05:01:51 argent nixos-upgrade-start[11227]: activating the configuration...
Oct 08 05:01:51 argent nixos-upgrade-start[11421]: setting up /etc...
Oct 08 05:01:51 argent polkitd[3984]: Reloading rules
Oct 08 05:01:51 argent polkitd[3984]: Collecting garbage unconditionally...
Oct 08 05:01:51 argent polkitd[3984]: Loading rules from directory /etc/polkit-1/rules.d
Oct 08 05:01:51 argent polkitd[3984]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
Oct 08 05:01:51 argent polkitd[3984]: Finished loading, compiling and executing 3 rules
Oct 08 05:01:51 argent polkitd[3984]: Reloading rules
Oct 08 05:01:51 argent polkitd[3984]: Collecting garbage unconditionally...
Oct 08 05:01:51 argent polkitd[3984]: Loading rules from directory /etc/polkit-1/rules.d
Oct 08 05:01:51 argent polkitd[3984]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
Oct 08 05:01:51 argent polkitd[3984]: Finished loading, compiling and executing 3 rules
Oct 08 05:01:51 argent systemd[1]: Reloading requested from client PID 11558 ('systemctl') (unit nixos-rebuild-switch-to-configuration.service)...
Oct 08 05:01:51 argent systemd[1]: Reloading...
Oct 08 05:01:52 argent systemd[1]: /etc/systemd/system/nvidia-persistenced.service:10: PIDFile= references a path below legacy directory /var/run/, updating /var/run/nvidia-persistenced/nvidia-persistenced.pid → /run/nvidia-persistence>
Oct 08 05:01:52 argent systemd[1]: Reloading finished in 417 ms.
Oct 08 05:01:52 argent systemd[1]: Couldn't stat device /dev/tun: No such file or directory
Oct 08 05:01:52 argent nixos-upgrade-start[11227]: restarting sysinit-reactivation.target
Oct 08 05:01:52 argent systemd[1]: Starting Re-setup tmpfiles on a system that is already running....
Oct 08 05:01:52 argent systemd[1]: Finished Re-setup tmpfiles on a system that is already running..
Oct 08 05:01:52 argent systemd[1]: Reached target Reactivate sysinit units.
Oct 08 05:01:52 argent systemd[1]: Reached target Local File Systems.
Oct 08 05:01:52 argent systemd[1]: Reached target Remote File Systems.
Oct 08 05:01:52 argent systemd[1]: Starting tailscaled-set.service...
Oct 08 05:01:52 argent systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
Oct 08 05:01:52 argent systemd[1]: Starting domainname.service...
Oct 08 05:01:52 argent systemd[1]: Starting Load Kernel Module efi_pstore...
Oct 08 05:01:52 argent systemd[1]: Starting Create SUID/SGID Wrappers...
Oct 08 05:01:52 argent systemd[1]: Update Boot Loader Random Seed was skipped because no trigger condition checks were met.
Oct 08 05:01:52 argent systemd[1]: tailscaled-set.service: Deactivated successfully.
Oct 08 05:01:52 argent systemd[1]: Finished tailscaled-set.service.
Oct 08 05:01:52 argent systemd[1]: domainname.service: Deactivated successfully.
Oct 08 05:01:52 argent systemd[1]: Finished domainname.service.
Oct 08 05:01:52 argent systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
Oct 08 05:01:52 argent systemd[1]: Finished Load Kernel Module efi_pstore.
Oct 08 05:01:52 argent systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
Oct 08 05:01:52 argent systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
Oct 08 05:01:52 argent systemd[1]: Finished Create SUID/SGID Wrappers.
```

Config of `system.autoUpgrade`
```nix
system.autoUpgrade = {
    enable = true;
    dates = "05:00";
    flake = "/etc/nixos";
    flags = [
      "--recreate-lock-file"
      "--commit-lock-file"
    ];
    allowReboot = true;
    rebootWindow = {
      lower = "05:00";
      upper = "07:30";
    };
  };
 ```

### Metadata

```console
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.05 (Uakari), 24.05.20241006.ecbc1ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/5cypwijbjdxmr4i7ckpq1in7f09547fc-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347315
