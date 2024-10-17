From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Thu, 17 Oct 2024 00:15:35 +0000
Message-ID: <348193.rc1803935554@nixpkgs.nixlore.dev>
In-Reply-To: <348193.rc1798427749@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.rc1798427749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1803935554
X-GitHub-Login: getchoo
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

> yeah, but i mean since no other "simple" wayland compositor comes with a polkit agent, why does niri get one? what is the polkit story for those on NixOS, anyway? what does one need to do to get a smoothly working polkit setup on e.g. Sway or Hyprland? is there actually a good reason to include this for niri in particular?

I can't really speak for other compositors, I just figured it would be nice here. It's recommended by upstream, already included in niri-flake for example, and it seems to be a hard thing to implement given all of this discussion. I can understand wanting to leave this up to the user, though -- I would just want some discussion about it rather than only "other modules don't"

> and although niri does recommend using the KDE polkit agent, there's actually no good objective reason why you must use that one

You can override the `ExecStart` here to change it pretty easily

> yeah, i'm sure polkit itself works fine, but that's not what i meant, though.

This is talking about the Polkit *agent* working fine, not just polkit itself

>  i really don't want to merge something that will cause subtle, hard-to-debug issues, for all the existing niri users

I haven't come across these in testing. We should probably get other people to check of course, but if the above commands work I'm not sure how this agent could fail elsewhere

> when i ask if this works smoothly, i mean can you run a full niri session with whatever auxiliary services (swaybg/swww, swayidle/hypridle, waybar/eww, swaync/mako/dunst, and such) and They Just Start Fine Without Issues?

If the service files for those services are written correctly, I'd think so
But I'm not sure what this has to do with us getting the Polkit agent's service right?
