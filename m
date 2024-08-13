From: "forest-cat" <forest-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.displayManager.defaultSession does not work with gdm when using hyprland or sway
Date: Tue, 13 Aug 2024 14:49:02 +0000
Message-ID: <334404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334404
X-GitHub-Login: forest-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
When using gdm as your displayManager and configuring autologin with hyprland or sway via the nixos option it does not start the hyprland or sway session and instead switches to xfce which i have installed too.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have Xfce and hyprland or sway enabled
2. Enable gdm as your displayManager
3. Enable Autologin for your preferred user via the autoLogin nixos option
4. Set the defaultSession to "hyprland" or "sway"
5. Reboot

### Expected behavior
A clear and concise description of what you expected to happen.
The displayManager (gdm) should automatically log me into my hyprland or sway desktop

### Additional context
Add any other context about the problem here.
Some parts of my `configuration.nix`
```nix
services.displayManager = {
    defaultSession = "hyprland";
      autoLogin = {
          enable = true;
          user = "<username>";
      };
  };
  services.xserver.displayManager.gdm = {
    enable = true;
    settings = {
      greeter = {
        IncludeAll = true;
      };
    };
  };

  # Hyperland
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };
```
### Notify maintainers
@stuebinm -Last change
@bobby285271 -Gnome Team
@hedning -Gnome Team
@jtojnar -Gnome Team
@dasj19 -Gnome Team

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.43, NixOS, 24.05 (Uakari), 24.05.20240801.0540572`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/0ma1jl6szmcx4pr9vsczrn7vw7f85b08-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334404
