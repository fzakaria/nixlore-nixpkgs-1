From: "Vladimir-csp" <Vladimir-csp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Mon, 19 Aug 2024 11:39:30 +0000
Message-ID: <335625.c2296367198@nixpkgs.nixlore.dev>
In-Reply-To: <335625@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#issuecomment-2296367198
X-GitHub-Login: Vladimir-csp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> uwsm finalize as I understand it, the compositor is supposed to run it at the end of its startup?
So for Hyprland, a exec-once = uwsm finalize should work in Hyprland config. 

Yes. It has to be executed by the compositor itself, because it relies on being in compositor's environment to get its vars. Hyprland can be configured to do everything by itself without relying on `uwsm finalize`, but you would have to tweak it's config anyway, and also disable special treatment in hyprland uwsm plugin.

Plus `uwsm finalize` also ensures correct order of downstream units, since when compositor's own autostart fires, this usually means compositor is really ready. Breakage at this point resulted in having special treatment in the first place (https://github.com/Vladimir-csp/uwsm/issues/14, https://github.com/hyprwm/Hyprland/issues/4217, https://github.com/hyprwm/Hyprland/issues/7083). Plus activation environment interaction that Hyprland does has its own issues mentioned in 7083).

> So $HOME/.config/uwsm-default-id? In NixOS, we prefer them in /etc, that makes it easy to dynamically create the config file using a NixOS option.

In the whole config hierarchy (`$XDG_CONFIG_HOME:$XDG_CONFIG_DIRS`). The most specific wins. You can put it in `/etc/xdg/`.

> In NixOS, we have this xsession-wrapper script, that is run after login into a X11 session. It does UWSM's job, but only for X11. I predict that in future, we might want UWSM (a Wayland session wrapper) to do the same...

Parts of this (profile and environment, activation environment management) is done by `wayland-wm-env@hyprland.desktop.service` at `-pre` target. Other parts (analog of running `.xsession`) should be done via user units and xdg autostart.
