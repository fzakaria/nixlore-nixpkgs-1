From: "tscolari" <tscolari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Displaylink + suspend hangs if not connected to displays
Date: Mon, 15 Jan 2024 10:30:54 +0000
Message-ID: <281104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281104
X-GitHub-Login: tscolari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The pre-sleep unit added to systemd by displaylink will hang and not finish execution if the laptop is not connected to the displays.

https://github.com/NixOS/nixpkgs/blob/d6e9e26d2351c4aa26adcd7ec96d2cbe9c7aaf0b/nixos/modules/hardware/video/displaylink.nix#L43-L55

This is the code relevant code that hangs. I'm unsure if it's the first or the second "read" block that blocks. But even using `-t 0` which means instant/no waiting, it hangs.

The workaround for me was to actually remove the pre-sleep from running before the suspend unit, otherwise the laptop would not sleep, have the battery drained - and not wake up correctly (as it never went to suspend in the first place).

(Not waking up correctly has the effects of no networking/wifi cards available, power off/restart not working - inhibitor already in place - etc...)

If anyone else find this bug and need a quick workaround, add this to configuration.nix:
```
  # pre-sleep is broken because of the displaylink script,
  # it will hang suspend if using the laptop stand alone.
  systemd.services."pre-sleep".wantedBy = lib.mkForce [ ];
```
(note that I'm not 100% sure how this might affect other pre-sleep tasks, or actually the displaylink functionality if connected to displays, on my laptop the displaylink code is the only one executed there).

Also this is the only entry in journalctl with an error, pasting here as it might help others with similar issue:
```
  `Jan 13 17:20:20 bebop .gnome-shell-wr[2962]: Failed to inhibit suspend: GDBus.Error:org.freedesktop.login1.OperationInProgress: The operation inhibition has been requested for is already running`
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. System on 23.11 (Laptop)
2. Have display link installed (570)
3. Issue a suspend through by closing the laptop lid or gnome->suspend menu item

### Expected behavior
Expect the suspend systemd job to start, and the system effectively go to sleep.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.72, NixOS, 23.11 (Tapir), 23.11.2936.428544ae95ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281104
