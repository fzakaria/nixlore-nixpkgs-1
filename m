From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Geolocation disabled seems to hinder GNOME Weather from starting
Date: Sun, 15 Dec 2024 14:37:20 +0000
Message-ID: <365381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365381
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The GNOME Weather app doesn't open when launched from the desktop (e.g. `Super` key, "weather", `Return`).

It opens when you run `gnome-weather` from the terminal, though. A deprecation warning is then shown and a JS LOG failure message (see below).

## Steps To Reproduce

Steps to reproduce the behavior:

1. On GNOME, press the `Super` key, type "weather" (to select the GNOME Weather application), and press the `Return` key
2. Nothing happens.
3. Press the `Super` key, type "term" (to select the GNOME Terminal application), and press the `Return` key
4. Type `gnome-weather` and press the `Return` key
5. The weather app starts up and outputs warnings and other logs in the terminal.

## Expected behavior

The GNOME Weather app starts up (when started from the desktop).

## Additional context
```js
$ gnome-weather 

(org.gnome.Weather:5299): Gjs-WARNING **: 14:25:56.052: The GObject property Adw.ViewSwitcherTitle.stack is deprecated.
0 MainWindow() ["resource:///org/gnome/Weather/js/app/window.js":76:60]
1 _createWindow() ["resource:///org/gnome/Weather/js/app/application.js":179:24]
2 vfunc_activate() ["resource:///org/gnome/Weather/js/app/application.js":213:24]
3 anonymous() ["resource:///org/gnome/Weather/js/app/main.js":46:30]
4 setTimeout/source<() ["resource:///org/gnome/gjs/modules/esm/_timers.js":72:9]
5 run() ["resource:///org/gnome/gjs/modules/script/mainloop.js":19:22]
6 <TOP LEVEL> ["resource:///org/gnome/Weather/js/app/main.js":53:18]

MESA-INTEL: warning: ../src/intel/vulkan_hasvk/anv_formats.c:752: FINISHME: support YUV colorspace with DRM format modifiers
MESA-INTEL: warning: ../src/intel/vulkan_hasvk/anv_formats.c:783: FINISHME: support more multi-planar formats with DRM modifiers
Gjs-Message: 14:25:56.347: JS LOG: Failed to connect to GeoClue2 service: GDBus.Error:org.freedesktop.DBus.Error.AccessDenied: Geolocation disabled for UID 1000
```
NOTE: The `MESA-INTEL: warning` seems to be unrelated: It is displayed for every GNOME app.

This issue might be related to #357955.

## Metadata
```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.64, NixOS, 25.05 (Warbler), 25.05.20241211.5d67ea6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/rhn4fkh7hqjlqs9j6naaq623qpl62yz0-source`
```
## Notify maintainers

@jtojnar @bobby285271 @hedning @dasj19

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365381
