From: "tianze0926" <tianze0926@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fcitx5: theme not working for some applications such as Firefox
Date: Wed, 01 Nov 2023 13:37:55 +0000
Message-ID: <264815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264815
X-GitHub-Login: tianze0926
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After choosing `Nord Dark` as the theme, it works on Alacritty and Chromium. But on Firefox it's still the default theme.

Linking `share/fcitx5` through the following option seems to be able to fix the problem:
```nix
environment.pathsToLink = [ "/share/fcitx5" ];
```
Maybe this can be added as a new option? But I am not sure whether this is the right way or whether it would cause other problems.

### Steps To Reproduce
Steps to reproduce the behavior:
1. In Firefox,
2. Start typing using fcitx5.
3. The theme would be the default one.

### Expected behavior
Theme settings should work on Firefox.

### Additional context

- Channel: `nixos-unstable`
- Compositor: `Hyprland`
- `fcitx5` options:

  ```nix
  i18n.inputMethod = {
    enabled = "fcitx5";
    fcitx5.addons = with pkgs; [
      fcitx5-gtk
      libsForQt5.fcitx5-qt
      fcitx5-chinese-addons
      fcitx5-lua
      nur.repos.cryolitia.fcitx5-nord
    ];
  };
  ```
### Notify maintainers
@ericsagnes

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.11 (Tapir), 23.11.20231026.63678e9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264815
