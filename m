From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: skanpage: failing to start on sway
Date: Mon, 22 Apr 2024 09:07:25 +0000
Message-ID: <305959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305959
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The kde package skanpage (both kde package and qt5 versions) fail to start if kde is not fully installed. The KDE package fails to find a wayland platform plugin (hinting at missing qt wrapping), while the qt5 version complains about missing kirigami before doing absolutely nothing but not terminating or opening a gui either.

### Steps To Reproduce
Steps to reproduce the behavior:
1. don't be on kde (i am on a relatively minimalistic sway, using vulkan renderer)
2. add skanpage to the packages (either kde or qt5 versions; not specifying will default to qt5 version)
3. launch skanpage from cli to get log
4. crash

### Expected behavior
Skanpage should start as usual.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
kdePackages.skanpage log:
```
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: xcb, linuxfb, minimalegl, eglfs, offscreen, minimal, vnc, vkkhrdisplay.


Aborted (core dumped)
```
libsForQt5.skanpage log:
```
QQmlApplicationEngine failed to load component
qrc:/qml/MainWindow.qml:389:9: Type Kirigami.AboutItem unavailable
file:///nix/store/mi0xg41b2rwxcqv87x8v7zhvycd8axkf-kirigami2-5.115.0/lib/qt-5.15.12/qml/org/kde/kirigami.2/AboutItem.qml:200:17: Type UrlButton unavailable
file:///nix/store/mi0xg41b2rwxcqv87x8v7zhvycd8axkf-kirigami2-5.115.0/lib/qt-5.15.12/qml/org/kde/kirigami.2/UrlButton.qml:9:1: invalid version plugin, expected <major>.<minor>
^C
```
If more information about my specific setup is required, https://git.grimmauld.de/Grimmauld/grimm-nixos-laptop/src/commit/984fe942d35b99e8e75df74a1563ffc56e5e503f might help, but i am happy to answer any questions that help resolving this.

### Notify maintainers

@K900 pinging you here, you were the one to init skanpage on kdePackages, it hasn't seen any non-trivial traffic since. The Qt5 skanpage does not have maintainers.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.6-zen1, NixOS, 24.05 (Uakari), 24.05.20240419.5c24cf2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.2`
 - channels(root): `"nixos"`
 - channels(grimmauld): `""`
 - nixpkgs: `/nix/store/v4pcs3nzx54m5bmxd39win0rgl2d2hbx-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305959
