From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hypridle: only run the service on Hyprland
Date: Thu, 21 Nov 2024 06:14:53 +0000
Message-ID: <355416.rc1851417709@nixpkgs.nixlore.dev>
In-Reply-To: <355416.rc1851394673@nixpkgs.nixlore.dev>
References: <355416@nixpkgs.nixlore.dev> <355416.rc1851394673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416#discussion_r1851417709
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/wayland/hypridle.nix b/nixos/modules/services/wayland/hypridle.nix
> @@ -10,17 +10,31 @@ let
> [...]
> -      user.services.hypridle.wantedBy = [ "graphical-session.target" ];
> -      user.services.hypridle.path = [
> +    systemd.packages = [ cfg.package ];
> +
> +    systemd.user.services.hypridle = {
> +      # Service should be only be started on Hyprland
> +      # this target is started by UWSM
> +      wantedBy = [ "wayland-session@Hyprland.target" ];

In my config I made it `before` and `partOf` `wayland-session@Hyprland.target` because I think of hypridle as belonging to the "Hyprland session" rather than the graphical-session directly. This would also be okay IMV.

I do find it a bit weird to depend on the session target rather than the wm service though as that's our actual dependency.
