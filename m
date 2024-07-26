From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM Breeze theme no longer working
Date: Fri, 26 Jul 2024 17:29:08 +0000
Message-ID: <330221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330221
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After the latest update on nixos-unstable, SDDM fails to use the SDDM theme. Instead, the default theme is used an an error message is displayed.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable Plasma 6 and SDDM
2. Boot into SDDM

### Expected behavior
SDDM uses the Breeze theme.

### Additional context
The following error is displayed (unfortunately, no entry in the journal):

The current theme cannot be loaded due to the errors below, please select another theme.
```
file:///run/current-systemd/sw/share/sddm/themes/breeze/Main.qml:169:25: Type Login unavailable
file:///run/current-systemd/sw/share/sddm/themes/breeze/Login.qml:77:5: Type PlasmaComponents3.TextField unavailable
qrc:/qt/qml/org/kde/plasma/componentsTextField.qml:10:1: module "org.kde.ksvg" is not installed
```
Interestingly, I have no idea what caused the error as the latest update didn't seem to touch any related components. The only possible option I saw linked against is Kirigami, which was changed with regards to its dependencies.

### Notify maintainers

@abbradar @ttuegel @k900

### Metadata

```$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.11 (Vicuna), 24.11.20240725.5ad6a14`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/xblysc3prg1zqsi59fr36nj6wdiqryzp-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330221
