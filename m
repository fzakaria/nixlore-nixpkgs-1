From: "Vladimir-csp" <Vladimir-csp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Sat, 09 Nov 2024 00:31:25 +0000
Message-ID: <347651.c2465939807@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2465939807
X-GitHub-Login: Vladimir-csp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know how systemd-xdg-activation-condition is supposed to be used but it doesn't smell nice at first smell IMHO.

`ExecCondition=/lib/systemd/systemd-xdg-autostart-condition "Hyprland" ""`

It takes two arguments: contents of OnlyShowIn and NotShowIn. It's Desktop Entry autostart logic. [This](https://github.com/Vladimir-csp/uwsm/blob/master/example-units/swayidle.service) is how I run swayidle.


> 2. Only after the compositor is up
> 3. The graphical session should only be considered up once hypridle is up (or has failed to start)

A tricky condition. Might try to squeeze it between generic and specific target if that won't cause a loop.

```
[Unit]
...
# deactivate with session
PartOf=graphical-session.target
# ordering
Before=graphical-session.target
After=wayland-session@Hyprland.target wayland-session@hyprland.desktop.target
...
[Service]
...
# low priorities
Slice=background-graphical.slice
...
[Install]
WantedBy=wayland-session@Hyprland.target wayland-session@hyprland.desktop.target
```
