From: "xinyifly" <xinyifly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Waybar not displayed in Sway after upgraded to 23.11
Date: Mon, 01 Jan 2024 04:34:11 +0000
Message-ID: <278004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278004
X-GitHub-Login: xinyifly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After I upgraded from 23.05 to 23.11, my configured waybar in sway does not launch automatically untill I reload sway several times.

### Steps To Reproduce
Steps to reproduce the behavior:
1. With home-manager config `wayland.windowManager.sway.config.bars = [{ command = "${pkgs.waybar}/bin/waybar"; }];`
2. Upgrade to 23.11 from 23.05
3. Reboot found that waybar is not displayed.

### Expected behavior
Waybar is not displayed.

### Screenshots

Under 23.11

![2024-01-01T12:37:28,137787239+08:00](https://github.com/NixOS/nixpkgs/assets/16129465/42237cd4-7612-4d63-8e9b-ace99f5f0564)

Under 23.05

![2024-01-01T12:37:50,371485005+08:00](https://github.com/NixOS/nixpkgs/assets/16129465/3479753e-e4af-47fd-b474-7dc27ad3486e)

### Additional context

Related configuration.nix
```
{
  programs.sway.enable = true;
  services.greetd.enable = true;
  services.greetd.settings.default_session = {
    user = "xinyifly";
    command = "sway";
  };
}
```
I didn't see any waybar process running on startup while it exists under 23.05

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.20231225.d02d818`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - channels(xinyifly): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278004
