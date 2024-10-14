From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Mon, 14 Oct 2024 22:29:15 +0000
Message-ID: <348193.rc1800194940@nixpkgs.nixlore.dev>
In-Reply-To: <348193.rc1798427749@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.rc1798427749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1800194940
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
> @@ -0,0 +1,73 @@
> [...]
> +        };
> +
> +        systemd = {
> +          packages = [ cfg.package ];
> +
> +          # Recommended by upstream
> +          # https://github.com/YaLTeR/niri/wiki/Important-Software#authentication-agent
> +          user.services.niri-polkit-agent = lib.mkIf config.security.polkit.enable {

> > is this really suitable for nixpkgs?
> 
> Considering this is actually a 1:1 copy of `${pkgs.polkit-kde-agent}/lib/systemd/user/plasma-polkit-agent.service`, I'd assume so

yeah, but i mean since no other "simple" wayland compositor comes with a polkit agent, why does niri get one? what is the polkit story for those on NixOS, anyway? what does one need to do to get a smoothly working polkit setup on e.g. Sway or Hyprland? is there actually a good reason to include this for niri in particular? the plasma polkit agent makes a lot of sense because *that polkit agent is made for that DE* and a DE is supposed to always include all these parts out of the box. niri doesn't necessarily fit either of those descriptions, and although niri does recommend using the KDE polkit agent, there's actually no good objective reason why you must use that one, it's not inherently linked to niri, unlike `xdg-desktop-portal-gnome` which *is* actually required for certain functionality (screencast, some output management in gnome control center) and directly interfaces with niri in a way no other xdg-desktop-portal could. that one is actually a dependency (albeit not a *hard* dependency; you can drop it and just Not Have Screencast, but there's no alternative), whereas the KDE polkit agent is just a "recommended software to go along with" like fuzzel, alacritty, swaybg, mako, and waybar; all of which can also reasonably be replaced with equivalents and you'll have the same functionality, actually

> > Are you confident that this works smoothly?
> 
> I can use `pkexec` and `run0` just fine. This should work the same as it does in the Plasma module

yeah, i'm sure polkit itself works fine, but that's not what i meant, though. maybe i wasn't clear, but i'm more concerned as to how it interacts with session management and service lifecycles. to be clear, not all of that is the fault of a polkit agent, but i'm just... tired... of dealing with systemd issues... and i know that's vague as hell, but i genuinely don't know the root cause, and this just has Bad Vibes because my polkit agent is systemd-janky and this looks a lot like it. i really don't want to merge something that will cause subtle, hard-to-debug issues, for all the existing niri users.

when i ask if this works smoothly, i mean can you run a full niri session with whatever auxiliary services (swaybg/swww, swayidle/hypridle, waybar/eww, swaync/mako/dunst, and such) and They Just Start Fine Without Issues? because right now i think my config has an all-time low number of issues, but from a quick search [i still seem to have one `swayidle`-related hack left](https://github.com/sodiboo/system/blob/2978f4d79c51a5bd7e38a9cd75e3ec9046aa7e75/lock.mod.nix#L123-L126). that question seems fairly disconnected from polkit, but i promise you, this is all a interconected with the most annoying relations, i've been tearing my hair out for months over this, and i just don't want to make it Worse.
