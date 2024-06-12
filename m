From: "ElrohirGT" <ElrohirGT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: where_is_my_sddm theme not being used despite being set.
Date: Wed, 12 Jun 2024 01:00:34 +0000
Message-ID: <319181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319181
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've tried settings the theme of my sddm config with the following snippets.

https://github.com/ElrohirGT/ConfigurationFiles/blob/8b061bcc34c5f0b87de9ce5e5591c241206eafbc/hosts/default/configuration.nix#L57-L68

https://github.com/ElrohirGT/ConfigurationFiles/blob/8b061bcc34c5f0b87de9ce5e5591c241206eafbc/hosts/default/configuration.nix#L100-L130

As you can see, I'm using "qt5" since qt6 stopped working due to [an issue when importing libraries](https://github.com/stepanzubkov/where-is-my-sddm-theme/issues/32)

qt5 works fine when testing the theme with `sddm-greeter --test-mode --theme {path to my config dir}`

![image](https://github.com/NixOS/nixpkgs/assets/45268815/4cba7c01-bc96-4bab-94f1-34aaee68b0be)

But when I login my display look like this instead:
![image](https://github.com/NixOS/nixpkgs/assets/45268815/5a61cb50-d6f5-4c06-803e-f35bc1812eb9)

The logs when running `sddm-greeter --test-mode`
```
[18:54:48.335] (II) GREETER: High-DPI autoscaling Enabled
[18:54:48.350] (II) GREETER: Reading from "/nix/store/b1m0ic6gl2wdfhsyyic11ff6za638aic-desktops/share/xsessions/i3+i3.desktop"
[18:54:48.350] (II) GREETER: Reading from "/nix/store/b1m0ic6gl2wdfhsyyic11ff6za638aic-desktops/share/xsessions/i3.desktop"
[18:54:48.350] (II) GREETER: Reading from "/nix/store/b1m0ic6gl2wdfhsyyic11ff6za638aic-desktops/share/xsessions/none+i3.desktop"
[18:54:48.351] (II) GREETER: Loading theme configuration from "qrc:/theme/theme.conf"
[18:54:48.352] (EE) GREETER: Socket error:  "QLocalSocket::connectToServer: Invalid name"
[18:54:48.421] (II) GREETER: Loading qrc:/theme/Main.qml...
[18:54:48.439] (WW) GREETER: file:///nix/store/f11rd3ima037z8b5axg8nkjgy9vk5pi3-sddm-unwrapped-0.21.0/lib/qt-5.15.12/qml/SddmComponents/LayoutBox.qml:35:5: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }
[18:54:48.490] (WW) GREETER: file:///nix/store/f11rd3ima037z8b5axg8nkjgy9vk5pi3-sddm-unwrapped-0.21.0/lib/qt-5.15.12/qml/SddmComponents/LayoutBox.qml:44:9: QML Image: Cannot open: file:///nix/store/f11rd3ima037z8b5axg8nkjgy9vk5pi3-sddm-unwrapped-0.21.0/share/sddm/flags/latam.png
[18:54:48.548] (WW) GREETER: qrc:/theme/Main.qml:41:5: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }
[18:54:48.549] (WW) GREETER: file:///nix/store/f11rd3ima037z8b5axg8nkjgy9vk5pi3-sddm-unwrapped-0.21.0/lib/qt-5.15.12/qml/SddmComponents/LayoutBox.qml:44:9: QML Image: Cannot open: file:///nix/store/f11rd3ima037z8b5axg8nkjgy9vk5pi3-sddm-unwrapped-0.21.0/share/sddm/flags/latam.png
[18:54:48.549] (II) GREETER: Adding view for "eDP-1" QRect(0,0 1920x1080)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. I know it's kinda unfair but try cloning my configuration and building from it with the flake using:
```bash
sudo nixos-rebuild boot --flake {flakepath}#foxatop
```
### Expected behavior
I expected the theme to work correctly and be setup when logged in, just as it worked before!

### Screenshots
Added on the description.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@name-snrl

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240531.805a384`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/i1aw9jjgxcvyd642s12kw3iasmarwd42-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319181
