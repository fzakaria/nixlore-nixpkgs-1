From: "Vladimir-csp" <Vladimir-csp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hypridle: only run the service on Hyprland
Date: Thu, 21 Nov 2024 12:43:02 +0000
Message-ID: <355416.rc1851990073@nixpkgs.nixlore.dev>
In-Reply-To: <355416.rc1851394673@nixpkgs.nixlore.dev>
References: <355416@nixpkgs.nixlore.dev> <355416.rc1851394673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416#discussion_r1851990073
X-GitHub-Login: Vladimir-csp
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

Units of service and target are bound, so there is no difference for dependencies. Targets are more frequently used as dependencies.
```
$ grep -r ^WantedBy= /lib/systemd/system | grep -cF .target
124
$ grep -r ^WantedBy= /lib/systemd/system | grep -cF .service
90
$ grep -r ^WantedBy= /lib/systemd/user | grep -cF .target
24
$ grep -r ^WantedBy= /lib/systemd/user | grep -cF .service
17
```
