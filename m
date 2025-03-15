From: "autumn-mck" <autumn-mck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sddm-astronaut: module QtMultimedia is not installed
Date: Sat, 15 Mar 2025 23:37:04 +0000
Message-ID: <390251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390251
X-GitHub-Login: autumn-mck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When attempting to use the sddm-astronaut theme (either with `sddm-greeter-qt6 --test-mode` or when booting), the theme is not applied, and an error saying 'module "QtMultimedia" is not installed' is displayed.

### Steps to reproduce

`sddm-greeter-qt6 --test-mode --theme /run/current-system/sw/share/sddm/themes/sddm-astronaut-theme/`

### Expected behaviour

The theme is applied without errors

### Screenshots

![Image](https://github.com/user-attachments/assets/1f3e2346-1c98-47f6-a88d-28c37f4f6af8)

### Relevant log output
```console
High-DPI autoscaling Enabled
Reading from "/nix/store/dvahrzgspx4da2icbd2zsnx9q1yjblz6-desktops/share/wayland-sessions/hyprland-uwsm.desktop"
Reading from "/nix/store/dvahrzgspx4da2icbd2zsnx9q1yjblz6-desktops/share/wayland-sessions/hyprland.desktop"
Reading from "/nix/store/dvahrzgspx4da2icbd2zsnx9q1yjblz6-desktops/share/wayland-sessions/plasma.desktop"
Reading from "/nix/store/dvahrzgspx4da2icbd2zsnx9q1yjblz6-desktops/share/xsessions/plasmax11.desktop"
Loading theme configuration from "/run/current-system/sw/share/sddm/themes/sddm-astronaut-theme//Themes/purple_leaves.conf"
Socket error:  "QLocalSocket::connectToServer: Invalid name"
Loading file:///run/current-system/sw/share/sddm/themes/sddm-astronaut-theme//Main.qml...
file:///run/current-system/sw/share/sddm/themes/sddm-astronaut-theme//Main.qml:10:1: module "QtMultimedia" is not installed 
     import QtMultimedia 
     ^
file:///run/current-system/sw/share/sddm/themes/sddm-astronaut-theme//Main.qml:10:1: module "QtMultimedia" is not installed 
     import QtMultimedia 
     ^
Fallback to embedded theme
file:///nix/store/hbjs07zkqhwsri17v1n41c84g1qx4qxn-sddm-unwrapped-0.21.0/lib/qt-6/qml/SddmComponents/LayoutBox.qml:35:5: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }
file:///nix/store/hbjs07zkqhwsri17v1n41c84g1qx4qxn-sddm-unwrapped-0.21.0/lib/qt-6/qml/SddmComponents/ComboBox.qml:105:9: QML Image: Cannot open: file:///nix/store/hbjs07zkqhwsri17v1n41c84g1qx4qxn-sddm-unwrapped-0.21.0/lib/qt-6/qml/SddmComponents/angle-down.png
file:///nix/store/hbjs07zkqhwsri17v1n41c84g1qx4qxn-sddm-unwrapped-0.21.0/lib/qt-6/qml/SddmComponents/ComboBox.qml:105:9: QML Image: Cannot open: file:///nix/store/hbjs07zkqhwsri17v1n41c84g1qx4qxn-sddm-unwrapped-0.21.0/lib/qt-6/qml/SddmComponents/angle-down.png
qrc:/theme/Main.qml:41:5: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }
Adding view for "eDP-1" QRect(0,0 1440x960)
Loading file:///run/current-system/sw/share/sddm/themes/sddm-astronaut-theme//Main.qml...
file:///run/current-system/sw/share/sddm/themes/sddm-astronaut-theme//Main.qml:10:1: module "QtMultimedia" is not installed 
     import QtMultimedia 
     ^
file:///run/current-system/sw/share/sddm/themes/sddm-astronaut-theme//Main.qml:10:1: module "QtMultimedia" is not installed 
     import QtMultimedia 
     ^
Fallback to embedded theme
```
### Additional context

Manually adding `kdePackages.qtmultimedia` fixes the issue - I tried to modify the package myself to fix the issue, but don't understand how nix packages work well enough to ensure it is kept as a runtime dependency

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.6, NixOS, 25.05 (Warbler), 25.05.20250313.573c650`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `""`
 - nixpkgs: `/nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source`

### Notify maintainers

@DaniD3v @uxodb

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390251
