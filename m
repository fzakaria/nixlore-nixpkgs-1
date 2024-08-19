From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Mon, 19 Aug 2024 11:21:24 +0000
Message-ID: <335625.c2296335604@nixpkgs.nixlore.dev>
In-Reply-To: <335625@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#issuecomment-2296335604
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `UWSM_FINALIZE_VARNAMES` is used to add variable names to `uwsm finalize`, and is amended by plugins.

`uwsm finalize` as I understand it, the compositor is supposed to run it at the end of its startup?

So for Hyprland, a `exec-once = uwsm finalize` should work in Hyprland config. Though I'd rather not have users to modify their Hyprland config at all. Can UWSM itself not execute it?  (the goal here is to minimise the work of from the end user) I was thinking if we could do it through this (UWSM's) NixOS option/or from the UWSM side.

> `uwsm-default-id` file in config hierarchy is read by uwsm for default ID.

So `$HOME/.config/uwsm-default-id`? In NixOS, we prefer them in `/etc`, that makes it easy to dynamically create the config file using a NixOS option.

In NixOS, we have this xsession-wrapper script, that is run after login into a X11 session. It does UWSM's job, but only for X11. I predict that in future, we might want UWSM (a Wayland session wrapper) to do the same...

https://github.com/NixOS/nixpkgs/blob/b46afe538da7262ce53b9f32b4a5c4d715d79801/nixos/modules/services/x11/display-managers/default.nix#L53-L130
