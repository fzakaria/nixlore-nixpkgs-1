From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Synology Drive debug messages and fails to load on startup
Date: Sun, 09 Jun 2024 01:45:18 +0000
Message-ID: <318399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318399
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running NixOS 24.05 with Hyprland, and I have a bash startup script to load any programs that I want to start in the background. Synology Drive is the only program that fails to start.

When I launch the synology-drive-client in terminal with either `synology-drive` or `synology-drive start`, I get the following messages:

```
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
QApplication: invalid style override passed, ignoring it.
    Available styles: Windows, Fusion
debug.message: Cannot find path by key "user_cloud_station_app_path"
debug.message: Cannot find path by key "user_cloud_station_data_path"
debug.message: Cannot find path by key "user_cloud_station_working_dir_path"
debug.message: Cannot find path by key "user_cloud_station_drive_ui_path"
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
QApplication: invalid style override passed, ignoring it.
    Available styles: Windows, Fusion
```
The app should load when opened from terminal, but the system tray applet will be missing.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the synology-drive-client 
2. Add the program to a bash startup script that hyprland can run at startup.
3. If that fails, try running synology-drive from terminal.
4. The app should load from terminal but with a missing system tray applet.

### Expected behavior
I expect the program to launch without the debug messages listed above, and it should also start with the system tray applet.

### Additional context
Similar behavior is documented by the same user in both of these links. Unfortunately, the solution posted was to mount the home partition without the "noexec" flag, but I don't think that applies on NixOS.
[https://community.synology.com/enu/forum/1/post/160966
](https://community.synology.com/enu/forum/1/post/160966
)[https://aur.archlinux.org/packages/synology-drive](https://aur.archlinux.org/packages/synology-drive)

### Notify maintainers
Maintainers @jcouyang and @MoritzBoehme FYI

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240601.b3b2b28`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/f3rv70nrmkfya581f1j2z9a6yx0b83np-source````

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318399
