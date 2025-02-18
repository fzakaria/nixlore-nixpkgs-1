From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gtk*: built with debug flags
Date: Tue, 18 Feb 2025 19:05:22 +0000
Message-ID: <383166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383166
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a question regarding the packaging of GTK in Nixpkgs rather than a bug report.
A while ago I've tried to run `walker` and ran into a strange issue, which is documented [here](https://github.com/abenz1267/walker/issues/235).

It was ruled out that Nixpkgs is at fault for the bug, due to building GTK4 with debug flags. When built in debug mode, GTK has [several assertions enabled](https://github.com/GNOME/gtk/blob/17ef4a92c2c08360da9f7a50f3d2283eeead8c04/gtk/gtkwindow.c#L5056), which cause `walker` to crash.

I'm curious about the decision to build GTK with debug flags, and what can be done to solve the issue, either here or in `walker` code.

Relevant links:
- GTK4 debug flags
https://github.com/NixOS/nixpkgs/blob/1ab9b7f2e746eb143afcfa3decbb6d5d0f9dd8ad/pkgs/development/libraries/gtk/4.x.nix#L182-L185
Updated dead link
https://docs.gtk.org/gtk4/building.html#debug-builds

- GTK3 debug flags
https://github.com/NixOS/nixpkgs/blob/1ab9b7f2e746eb143afcfa3decbb6d5d0f9dd8ad/pkgs/development/libraries/gtk/3.x.nix#L177-L179
Updated dead link
https://docs.gtk.org/gtk3/building.html#extra-configuration-options

## Notify Maintainers

@NixOS/gnome
@raskin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383166
