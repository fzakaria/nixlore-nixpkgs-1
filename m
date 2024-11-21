From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyprland: adds programs.hyprland.withUWSM option
Date: Thu, 21 Nov 2024 07:21:37 +0000
Message-ID: <355959.rc1851489677@nixpkgs.nixlore.dev>
In-Reply-To: <355959.rc1851400799@nixpkgs.nixlore.dev>
References: <355959@nixpkgs.nixlore.dev> <355959.rc1851400799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355959#discussion_r1851489677
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
> @@ -85,6 +96,22 @@ in
> [...]
> +      (lib.mkIf (cfg.withUWSM) {
> +        programs.uwsm.enable = true;
> +        # Configure UWSM to launch Hyprland from a display manager like SDDM
> +        programs.uwsm.waylandCompositors = {
> +          hyprland = {
> +            prettyName = "Hyprland";
> +            comment = "Hyprland compositor managed by UWSM";
> +            binPath = "/run/current-system/sw/bin/Hyprland";

> The global bin is a moving target however which makes a mismatch possible.

Agreed, but if two packages providing the same `bin` at the same time, it will conflict AFAIK during rebuild and fail.

This actually isn't an issue since Hyprland wayland-sessions desktop file itself just has `Exec=Hyprland`
