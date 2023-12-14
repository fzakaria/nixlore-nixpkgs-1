From: "axgfn" <axgfn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `gnomeExtensions.gtk4-desktop-icons-ng-ding` broken on NixOS 23.11
Date: Thu, 14 Dec 2023 03:02:17 +0000
Message-ID: <274129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274129
X-GitHub-Login: axgfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The GNOME Shell extension `gnomeExtensions.gtk4-desktop-icons-ng-ding` doesn't seem to work on the latest NixOS 23.11 release.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install GNOME Shell and `gnomeExtensions.gtk4-desktop-icons-ng-ding` on NixOS 23.11 (or probably NixOS unstable as well).
2. Activate the extension.

### Expected behavior
Icons should appear on the desktop.

### Additional context
Opening the extension settings produces the following error:
```
The settings of extension gtk4-ding@smedius.gitlab.com had an error:

TypeError: settings is null

Stack trace:

addActionRowSelector@file:///home/alex/.nix-profile/share/gnome-shell/extensions/gtk4-ding@smedius.gitlab.com/app/adwPreferencesWindow.js:303:9
getAdwPreferencesWindow@file:///home/alex/.nix-profile/share/gnome-shell/extensions/gtk4-ding@smedius.gitlab.com/app/adwPreferencesWindow.js:253:29
fillPreferencesWindow@file:///home/alex/.nix-profile/share/gnome-shell/extensions/gtk4-ding@smedius.gitlab.com/prefs.js:41:27
_loadPrefs@resource:///org/gnome/Shell/Extensions/js/extensionPrefsDialog.js:36:18
async*_init@resource:///org/gnome/Shell/Extensions/js/extensionPrefsDialog.js:21:14
ExtensionPrefsDialog@resource:///org/gnome/Shell/Extensions/js/extensionPrefsDialog.js:12:4
OpenExtensionPrefsAsync@resource:///org/gnome/Shell/Extensions/js/extensionsService.js:139:33
async*_handleMethodCall@resource:///org/gnome/gjs/modules/core/overrides/Gio.js:373:35
_wrapJSObject/<@resource:///org/gnome/gjs/modules/core/overrides/Gio.js:408:34
_init/GLib.MainLoop.prototype.runAsync/</<@resource:///org/gnome/gjs/modules/core/overrides/GLib.js:266:34
```
### Notify maintainers

@piegamesde
@jtojnar
@4JX

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.65, NixOS, 23.11 (Tapir), 23.11.20231207.b4372c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/store/vdap779dm1xfpr35xvfb9a1yiqiw9n89-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274129
