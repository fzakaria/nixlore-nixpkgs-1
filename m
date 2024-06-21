From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: set path order for systemd user services
Date: Fri, 21 Jun 2024 22:30:08 +0000
Message-ID: <320737.rc1649475317@nixpkgs.nixlore.dev>
In-Reply-To: <320737.rc1644193788@nixpkgs.nixlore.dev>
References: <320737@nixpkgs.nixlore.dev> <320737.rc1644193788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320737#discussion_r1649475317
X-GitHub-Login: eclairevoyant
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

In any case I believe the concern with this PR was addressed, and our discussion is more about future improvements.
