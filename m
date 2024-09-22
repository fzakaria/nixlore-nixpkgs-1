From: "mdietrich16" <mdietrich16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM astronaut theme does not work (not qt6 compatible?)
Date: Sun, 22 Sep 2024 11:12:48 +0000
Message-ID: <343702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343702
X-GitHub-Login: mdietrich16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using SDDM from NixOS-unstable and sddm-astronaut-theme also from NixOS-unstable do not work together. Neither setting the theme in the SDDM module configuration nor trying `sddm-greeter --test-mode --theme /run/current-system/sw/share/sddm/themes/sddm-astronaut-theme/` works, SDDM starts but shows the default theme with the following error message in red:

```
The current theme cannot be loaded due to the errors below, please select another theme.
file:///run/current-system/sw/share/sddm/themes/sddm-astronaut-theme/Main.qml: Library import requires a version
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update to newest nixos-unstable
2. Set
```nix
    services.displayManager = {
      defaultSession = "hyprland";
      sddm = {
        enable = true;
        wayland.enable = true;
        # theme = "sddm-astronaut-theme";
      };
    };
    environment.systemPackages = with pkgs; [
      sddm-astronaut
      sddm-sugar-dark
      sddm-chili-theme
    ];

``` 
somewhere in config.
3. Reboot (or run `sddm-greeter --test-mode --theme /run/current-system/sw/share/sddm/themes/sddm-astronaut-theme/`)
4. ...
5. Profit! No, actually the default theme shows up with a big red error message.

### Expected behavior
Astronaut theme should appear.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
The other themes I installed work, i.e. sddm-sugar-dark and sddm-chili-theme.

### Notify maintainers
@DaniD3v

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.11 (Vicuna), 24.11.20240919.c04d565`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/hiasfhl8f5yy88hcfbr3s8s4bm63wsjw-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343702
