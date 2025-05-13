From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Window managers should be wrapped with dbus-run-session
Date: Tue, 13 May 2025 19:43:17 +0000
Message-ID: <406755.c2877753871@nixpkgs.nixlore.dev>
In-Reply-To: <406755@nixpkgs.nixlore.dev>
References: <406755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406755#issuecomment-2877753871
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, I use sway without `dbus-run-session`, and I don't recall any issues with opening links in the past year or so.

This is because we already configure some variables and import them to dbus and systemd enviornment with the sway NixOS module. It also wraps it with dbus-run-session (https://github.com/NixOS/nixpkgs/blob/d89fc19e405cb2d55ce7cc114356846a0ee5e956/nixos/modules/programs/wayland/sway.nix#L52-L58)


I remember we had a solution for this in Hyprland module too. By importing PATH explicitly to systemd user environment. (https://github.com/NixOS/nixpkgs/blob/d89fc19e405cb2d55ce7cc114356846a0ee5e956/nixos/modules/programs/wayland/hyprland.nix#L92-L96)

Nowadays a better approach is to use uwsm instead (available as `programs.uwsm`, once you configure it with your WM, it will automatically wrap it with appropriate systemd variables, dbus and xdg env, and manage user session.
