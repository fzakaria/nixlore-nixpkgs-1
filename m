From: "4JX" <4JX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gnomeExtensions.gtk4-desktop-icons-ng-ding` broken on NixOS 23.11
Date: Fri, 19 Jan 2024 23:46:07 +0000
Message-ID: <274129.c1901318905@nixpkgs.nixlore.dev>
In-Reply-To: <274129@nixpkgs.nixlore.dev>
References: <274129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274129#issuecomment-1901318905
X-GitHub-Login: 4JX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like that did the trick, there's still
```
Jan 20 00:27:07 terra .gnome-shell-wr[2433988]: Gtk4-DING: GNOME nautilus 45.2.1
Jan 20 00:27:07 terra .gnome-shell-wr[2433988]: Gtk4-DING: ** Message: 00:27:07.327: Connecting to org.freedesktop.Tracker3.Miner.Files
Jan 20 00:27:07 terra .file-roller-wr[2435276]: Using GtkSettings:gtk-application-prefer-dark-theme together with HdyStyleManager is unsupported. Please use HdyStyleManager:color-scheme instead.
Jan 20 00:27:07 terra .gnome-shell-wr[2433988]: Gtk4-DING:   _init/GLib.MainLoop.prototype.runAsync/</<@resource:///org/gnome/gjs/modules/core/overrides/GLib.js:266:34
Jan 20 00:27:07 terra .gnome-shell-wr[2433988]: Gtk4-DING:   @file:///nix/store/5l84jh85bvg60a93p5a1254s24lgycd0-gnome-shell-extension-gtk4-desktop-icons-ng-ding-70/share/gnome-shell/extensions/gtk4-ding@smedius.gitlab.com/app/.ding.js-wrapped:258:21
Jan 20 00:27:07 terra .gnome-shell-wr[2433988]: Gtk4-DING:   @file:///nix/store/5l84jh85bvg60a93p5a1254s24lgycd0-gnome-shell-extension-gtk4-desktop-icons-ng-ding-70/share/gnome-shell/extensions/gtk4-ding@smedius.gitlab.com/app/.ding.js-wrapped:238:26
Jan 20 00:27:07 terra .gnome-shell-wr[2433988]: Gtk4-DING:   DesktopManager@file:///nix/store/5l84jh85bvg60a93p5a1254s24lgycd0-gnome-shell-extension-gtk4-desktop-icons-ng-ding-70/share/gnome-shell/extensions/gtk4-ding@smedius.gitlab.com/app/desktopManager>
Jan 20 00:27:07 terra .gnome-shell-wr[2433988]: Gtk4-DING:   init@file:///nix/store/5l84jh85bvg60a93p5a1254s24lgycd0-gnome-shell-extension-gtk4-desktop-icons-ng-ding-70/share/gnome-shell/extensions/gtk4-ding@smedius.gitlab.com/app/preferences.js:143:14
Jan 20 00:27:07 terra .gnome-shell-wr[2433988]: Gtk4-DING:   _monitorTerminalSettings@file:///nix/store/5l84jh85bvg60a93p5a1254s24lgycd0-gnome-shell-extension-gtk4-desktop-icons-ng-ding-70/share/gnome-shell/extensions/gtk4-ding@smedius.gitlab.com/app/pref>
Jan 20 00:27:07 terra .gnome-shell-wr[2433988]: Gtk4-DING:   _updateTerminalSettings@file:///nix/store/5l84jh85bvg60a93p5a1254s24lgycd0-gnome-shell-extension-gtk4-desktop-icons-ng-ding-70/share/gnome-shell/extensions/gtk4-ding@smedius.gitlab.com/app/prefe>
Jan 20 00:27:07 terra .gnome-shell-wr[2433988]: Gtk4-DING: (gjs:2435259): Gjs-WARNING **: 00:27:07.295: Unhandled promise rejection. To suppress this warning, add an error handler to your promise chain with .catch() or a try-catch block around your await >
Jan 20 00:27:07 terra .gnome-shell-wr[2433988]: Gtk4-DING: Gjs-Console-Message: 00:27:07.291: Detected async api for thumbnails
Jan 20 00:27:07 terra .gnome-shell-wr[2433988]: com.desktop.dingextension DBus Name Acquired
Jan 20 00:27:07 terra .gnome-shell-wr[2433988]: gtk4-DING enabled.
Jan 20 00:27:07 terra .gnome-shell-wr[2433988]: Launching Gtk4-DING process
```
But it doesn't seem nixos related and the extension appears to work
![image](https://github.com/NixOS/nixpkgs/assets/79868816/e95573c6-a324-4806-9ad1-62cfc14c1b02)

Nixpkgs branch: https://github.com/4JX/nixpkgs/tree/gtk4-ding70
And personal setup commit: https://github.com/4JX/nixos-config/commit/102de5557ea07e1f581c779dd07ccfb2d2f2aa90
