From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us support notice for wayland screensharing - no longer can screenshare.
Date: Tue, 11 Mar 2025 16:11:18 +0000
Message-ID: <322970.c2714923558@nixpkgs.nixlore.dev>
In-Reply-To: <322970@nixpkgs.nixlore.dev>
References: <322970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322970#issuecomment-2714923558
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, screen sharing in Wayland Gnome works for me using the Flatpak on NixOS (`flatpak install --user flathub us.zoom.Zoom` combined with `services.flatpak.enable`). It _does_ have a hilarious bug where it only works _once_ in the process lifetime -- to screenshare again, I need to restart zoom. 🙄

To me, that indicates a few things:

1. Our current way of packaging is running afoul of detection logic built into Zoom that's trying to see if screensharing is possible on Wayland -- and that detection logic assumes things about paths in an FHS way.
2. Rather than using `patchelf` and mutating the binary distributed with Zoom, we need to use `buildFHSEnv` and create a bubblewrap environment, similar to how `flatpak` does it, so that Zoom naturally sees the correct dependencies.
3. There's more debugging to do with Pipewire to do, to see why it works the first time and not any subsequent time. I'm assuming that there's some misconfiguration with Pipewire in NixOS that's at the source of the issue.

I haven't found the dedicated block of time to work through all of these things, so I'm suffering the daily "ugh factor" of not being able to screenshare repeatedly, but **it does work once** on NixOS on master. So no need to pin things.
