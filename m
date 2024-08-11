From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcmanfm-qt: `cannot open display` under wayland
Date: Sun, 11 Aug 2024 18:19:53 +0000
Message-ID: <333964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333964
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If i understand it correctly, `pcmanfm-qt` 2.0 is supposed to run under [pure wayland](https://github.com/lxqt/pcmanfm-qt/issues/1871).

However, if i run `pcmanfm-qt` in `hyprland` without `xwayland` or in `niri` i'm getting:
```
$ pcmanfm-qt                                                                                                                                     

(pcmanfm-qt:4471): Gtk-WARNING **: 20:09:24.876: cannot open display:
```
I've set the following environment variables but it doesn't help:
```
environment {
    XDG_CURRENT_DESKTOP "niri"
    XDG_SESSION_DESKTOP "niri"
    XDG_SESSION_TYPE "wayland"
    SDL_VIDEODRIVER "wayland"
    CLUTTER_BACKEND "wayland"
    MOZ_ENABLE_WAYLAND "1"
    NIXOS_OZONE_WL "1"
    _JAVA_AWT_WM_NONREPARENTING "1"
    GDK_BACKEND "wayland"
    QT_QPA_PLATFORM "wayland"
    QT_AUTO_SCREEN_SCALE_FACTOR "1"
    QT_WAYLAND_DISABLE_WINDOWDECORATION "1"
}
```
Is there maybe something missing from the package definition?

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `pcmanfm-qt` in `hyprland` without `xwayland` or in `niri`

### Expected behavior
`pcmanfm-qt` works normally.

### Notify maintainers
@romildo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.3, NixOS, 24.11 (Vicuna), 24.11.20240809.5e0ca22`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0jr2kk95c34c0b6yxi75q4fqgb43kqkm-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333964
