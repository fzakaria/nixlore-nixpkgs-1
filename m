From: "orowith2os" <orowith2os@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support for disabling X11 or Wayland sessions
Date: Sun, 16 Feb 2025 01:24:02 +0000
Message-ID: <382463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382463
X-GitHub-Login: orowith2os
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNOME and KDE both provide Wayland and X11 sessions, and some other distributions (like Fedora) are disabling the X11 sessions out of the box.

This is achieved by splitting the sessions into their own packages, and having users install the X11 sessions explicitly: https://packages.fedoraproject.org/pkgs/gnome-session/gnome-session-wayland-session/

I think it would be useful for nixpkgs to provide options for the desktop/displayManagers to disable or enable x11 or Wayland, as desired. This wouldn't need to be a complete rebuild, but rather just removing the files required for those specific sessions (for X11, you'd remove the xserver and x11 session file, and for Wayland, only the Wayland session file, since that's built into the compositor.) 

The cases where a user would want these are varied, and I'm not going to bother listing them out here. All I know is that I want to disable the X11 session so it doesn't show in GDM and I only have Xwayland on my system. 

IMO the nuclear option here is to rebuild the entire system without X11, which isn't far fetched, but unnecessary for my concerns here. And doing so leads to things like https://github.com/NixOS/nixpkgs/issues/370371, which is weird. But being able to build without any X11 backends for apps would be nice.

It looks like some relevant bits are the following:

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/display-managers/default.nix#L150

https://github.com/NixOS/nixpkgs/blob/nixos-24.11/nixos/modules/services/x11/xserver.nix#L696

---
GitHub: https://github.com/NixOS/nixpkgs/issues/382463
