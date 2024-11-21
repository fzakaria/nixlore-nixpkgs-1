From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hypridle: only run the service on Hyprland
Date: Thu, 21 Nov 2024 05:59:39 +0000
Message-ID: <355416.rc1851405391@nixpkgs.nixlore.dev>
In-Reply-To: <355416.rc1851394673@nixpkgs.nixlore.dev>
References: <355416@nixpkgs.nixlore.dev> <355416.rc1851394673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416#discussion_r1851405391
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

These two targets do not exist on NixOS. We've explicitly limited this module to only work with the `programs.hyprland.withUWSM` option which only creates the `wayland-session@Hyprland.target`. (I'd prefer a stronger API than the Hyprland package's binary name here but that's something our uwsm module would need to offer.)

We also want to order hypridle `before` the wayland session so that it's only considered up when hypridle has actually started. (`Wants=` does not imply any order.)
