From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fcitx5-qt/obs: obs segfaults due to fcitx5-qt, using wrong version too.
Date: Sat, 29 Jun 2024 07:25:49 +0000
Message-ID: <323318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323318
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
 ```
  .obs-wrapped[733037]: segfault at 10 ip 00007faf512d2c61 sp 00007ffff42a2580 error 4 in libFcitx5Qt6DBusAddons.so.5.1.4[3cc61,7faf512a9000+3e000] likely on CPU 0 (core 0, socket 0)
```
### Steps To Reproduce
Steps to reproduce the behavior:
* open obs
* check dmesg for segfault in fcitx

### Expected behavior
obs opens.

### Additional context
https://github.com/fcitx/fcitx5-qt/issues/59

### Notify maintainers
obs: @eclairevoyant @jb55 @materus @fpletz

fcitx5-qt: @poscat

### Metadata
```
 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.0-rc4-bcachefs-unstable-3a3daab, NixOS, 24.11 (Vicuna), 24.11.20240620.d603719`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(daniel): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/xfpiyfgf6y30fxk5ngv0cjn474qfr3sj-source`
```
```
nix eval .\#homeConfigurations.daniel@Purple-Sunrise.pkgs.qt6Packages.fcitx5-qt.version
"5.1.6"
```
```
 nix eval self\#nixosConfigurations.Purple-Sunrise.pkgs.qt6Packages.fcitx5-qt.version
"5.1.6"
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323318
