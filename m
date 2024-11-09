From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Sat, 09 Nov 2024 00:43:15 +0000
Message-ID: <347651.c2465946811@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2465946811
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It takes two arguments: contents of OnlyShowIn and NotShowIn. It's Desktop Entry autostart logic. [This](https://github.com/Vladimir-csp/uwsm/blob/master/example-units/swayidle.service) is how I run swayidle.

Ah this is the same weird syntax that portals also use to limit in which desktops they run.

Yeah I think I'd prefer us to use proper systemd dependencies to implement this. Users could opt to use this if they wish though.

> ```
> # deactivate with session
> PartOf=graphical-session.target
> # ordering
> Before=graphical-session.target
> After=wayland-session@Hyprland.target wayland-session@hyprland.desktop.target
> ```

Interesting, is there a specific reason to prefer graphical-session over the wayland-session@ for these? I would have thought it'd be more fitting to have it be part of the hyprland-specific session.

Same question for `After=wayland-session@`: is there a reason for that or would `Before` also work; making the `wayland-session@` target the point at which the hyprland-session would be considered up?

> # low priorities
> Slice=background-graphical.slice

Ooh, this is a thing?

Do you have documentation how this works/what this does? I wasn't able to find it in the readme.

I'm not sure we want to de-prio hypridle though as it is responsible for starting the screen lock which should happen *promptly*.
