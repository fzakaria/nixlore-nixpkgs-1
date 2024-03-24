From: "myned" <myned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Temporary ABI incompatibility between plugins built for upstream rofi and rofi-wayland
Date: Sun, 24 Mar 2024 04:47:34 +0000
Message-ID: <298539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298539
X-GitHub-Login: myned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Plugins that are built for release rofi (1.7.5) are [ABI incompatible](https://github.com/lbonn/rofi/issues/96) with rofi-wayland (1.7.5+wayland2/3) until the next upstream release, resulting in runtime errors when attempting to run rofi with those plugins enabled (namely rofi-calc):
```
(process:124485): Rofi-WARNING **: 23:02:32.891: ABI version of plugin: 'calc.so' does not match: 00000006 expecting: 00000007
```
Those plugins need to be built against rofi-wayland instead of upstream rofi. This can be worked around in nixpkgs by overriding the rofi-unwrapped package in the plugin module:
```
(pkgs.rofi-calc.override {
  rofi-unwrapped = rofi-wayland-unwrapped;
})
```
### Steps To Reproduce
1. Build rofi-wayland with rofi-calc plugin (overlay or home-manager)
2. Execute `rofi -modes calc -show calc` in terminal
3. Observe error message "Mode calc is not found." with above warning printed in terminal

### Expected behavior
3. Observe rofi-calc operating normally

### Additional context
This is more a reference for those encountering the bug than an actionable issue.

The incompatibility should only last until the next rofi release, but something of this nature that requires different build inputs for plugins may occur again in the future considering that rofi-wayland strays behind upstream by design. In which case, anything that can be done through nixpkgs would be welcome, though home-manager seems like it would be the best place to handle that as it already exposes options for plugins.

### Notify maintainers
rofi(-wayland): @bew
rofi-calc: @luc65r @albakham

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-zen1, NixOS, 24.05 (Uakari), 24.05.20240323.44d0940`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/amxd2p02wx78nyaa4bkb0hjvgwhz1dq7-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298539
