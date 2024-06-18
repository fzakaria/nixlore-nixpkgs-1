From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: set path order for systemd user services
Date: Tue, 18 Jun 2024 13:27:43 +0000
Message-ID: <320737.rc1644468899@nixpkgs.nixlore.dev>
In-Reply-To: <320737.rc1644193788@nixpkgs.nixlore.dev>
References: <320737@nixpkgs.nixlore.dev> <320737.rc1644193788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320737#discussion_r1644468899
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
> @@ -63,7 +63,7 @@ in
>  
>        systemd = lib.mkIf cfg.systemd.setPath.enable {
>          user.extraConfig = ''
> -          DefaultEnvironment="PATH=$PATH:/run/current-system/sw/bin:/etc/profiles/per-user/%u/bin:/run/wrappers/bin"
> +          DefaultEnvironment="PATH=/run/wrappers/bin:/etc/profiles/per-user/%u/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:$PATH"

This option was rolled out specifically to mitigate a Hyprland bug where opening apps using `xdg-portal` service was not possible. Clicking discord/telegram links from a browser would fail to open the telegram app, without this option. This was applicable for every apps.

This was done without the *current usecase* in mind.

Another workaround for this was to run
`dbus-update-activation-environment --systemd --all` activation which would would import all system variables, including PATH, or just selectively import PATH using systemctl.
