From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixOS KDE plasma emojis missing in notifications
Date: Sat, 22 Jun 2024 20:06:02 +0000
Message-ID: <321826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321826
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
![Screenshot_20240622_204926](https://github.com/NixOS/nixpkgs/assets/41551785/2bc592ac-28ed-4a7f-8480-93241c65cd5f)
It's not all emojis that are missing, it's the equivalent of [this issue](https://superuser.com/questions/1800068/notification-box-in-kde-plasma-does-not-display-all-emoji-as-coloured) in stack exchange.

### Steps To Reproduce
Install plasma 6, in my case:
```nix
    services = {
      xserver.enable = lib.mkOverride 1010 true; # Enable the X11 windowing system.
      displayManager = {
        autoLogin.enable = lib.mkOverride 1010 true;
        autoLogin.user = lib.mkOverride 1010 "${config.mySystem.user}"; # TODO
        sddm = {
	        wayland.enable = true;
          enable = lib.mkOverride 1010 true;
        };
        defaultSession = lib.mkOverride 1010 "plasma"; # "none+bspwm" or "plasma"
      };
      desktopManager.plasma6 = {
        enable = lib.mkOverride 1010 true;
        enableQt5Integration = true;
        # supportDDC = true; # doesnt work with nvidia # to support changing brightness for external monitors (https://discourse.nixos.org/t/how-to-enable-ddc-brightness-control-i2c-permissions/20800)
      };
      # windowManager.bspwm.enable = true; # but doesn't work
    };
    environment.systemPackages = with pkgs; [
      # FOR PLASMA DESKTOP
      sddm-kcm # for sddm configuration in settings
    ];
```
If needed, [here](https://github.com/Yeshey/nixOS-Config) is my config.

### Expected behavior
![Screenshot_20240622_204426](https://github.com/NixOS/nixpkgs/assets/41551785/8ab1c6bc-2f13-4bae-af86-a5ae2ed84149)

### Workaround
Following [this](https://groups.google.com/g/linux.debian.bugs.dist/c/YLgE4_-sCbQ?pli=1) thread, as a workaround we can use the file Kubuntu uses, putting the file `56-kubuntu-noto.conf` attached below in `~/.config/fontconfig/conf.d/`.
FILE ATTACHED: [56-kubuntu-noto.txt](https://github.com/user-attachments/files/15938152/56-kubuntu-noto.txt), change the name to ``56-kubuntu-noto.conf``.

Or use this home manager configuration:
```nix
home.file.".config/fontconfig/conf.d/56-kubuntu-noto.conf".source = ./56-kubuntu-noto.conf; # point to the file
```
### Additional context
I don't know if nixOS is interested in delivering a custom desktop environment experience or just the default experience, if not, maybe a option could be provided? In either case having this issue might help someone that has a similar problem.

### Notify maintainers

@K900 @oxalica @SuperSandro2000

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240606.9b5328b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.11, nixpkgs"`
 - channels(yeshey): `""`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321826
