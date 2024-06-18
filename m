From: "Reputable2772" <Reputable2772@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hyprland: Order of PATH Environment Variable is incorrect for user services
Date: Tue, 18 Jun 2024 09:45:02 +0000
Message-ID: <320734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320734
X-GitHub-Login: Reputable2772
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In the file, nixos/modules/programs/wayland/hyprland.nix, the priority for the PATH is set incorrectly with `/run/wrappers/bin` at the end. This causes permission issues with systemd services.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a systemd user service, which uses any file in `/run/wrappers/bin` in the `Exec=` line.
2. Run the systemd service.

### Expected behavior
Permissions errors should not have occurred with the systemd service.

### Additional context
Current workaround.
```
programs.hyprland.systemd.setPath.enable = false;
systemd.user.extraConfig = ''
  DefaultEnvironment="PATH=/run/wrappers/bin:/etc/profiles/per-user/%u/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:$PATH"
'';
```
### Notify maintainers

@fufexan

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3-zen1, NixOS, 24.11 (Vicuña), 24.11.20240612.57d6973`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.1`
 - nixpkgs: `/nix/store/dydg48djlykksz8cxq0xjplyxpa9pvf4-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320734
