From: "cezdro" <cezdro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suspend/resume loop on GNOME with `hardware.nvidia.powerManagement` enabled
Date: Fri, 23 Aug 2024 08:35:03 +0000
Message-ID: <336723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336723
X-GitHub-Login: cezdro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When `hardware.nvidia.powerManagement` is enabled and suspend is triggered by idling (default delay is 15 minutes) or the power button (set to suspend by default in GNOME), then resuming doesn't work properly — sometimes a few seconds after resuming the screen blanks and sometimes the computer suspends.

There are quite a few bug reports on the GNOME GitLab repository, but I noticed that most of the people affected, if not all, are NixOS users, so I think that the problem is on the NixOS side — [Discourse thread](https://discourse.nixos.org/t/suspend-resume-cycling-on-system-resume/32322), [#687](https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/issues/687), [#729](https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/issues/729), [#771](https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/issues/771). It seems that gsd-power has something to do with the problem.

### Steps To Reproduce
Steps to reproduce the behavior:
1. On the computer with the NVIDIA graphic card, enable `hardware.nvidia.powerManagement` and GNOME.
2. Build and switch the system configuration.
3. Log into the GNOME session.
4. Wait 15 minutes or press the power button.
5. After the computer suspends, wake it up and log in.

### Expected behavior
Computer shouldn't go back to sleep unless the keyboard and/or mouse aren't moving.

### Screenshots
N/A

### Additional context
I am running the Wayland session. The GPU is NVIDIA GTX 1050.

### Notify maintainers

- GNOME team: @bobby285271 @hedning @jtojnar @dasj19
- Added the `powerManagement` option @eadwu

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7-zen1, NixOS, 24.05 (Uakari), 24.05.20240630.7dca152`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.2`
 - nixpkgs: `/nix/store/88ii9yk46c0acdrv14lgvpxn0a23afv8-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336723
