From: "Reputable2772" <Reputable2772@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: set path order for systemd user services
Date: Tue, 18 Jun 2024 13:31:32 +0000
Message-ID: <320737.rc1644475098@nixpkgs.nixlore.dev>
In-Reply-To: <320737.rc1644193788@nixpkgs.nixlore.dev>
References: <320737@nixpkgs.nixlore.dev> <320737.rc1644193788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320737#discussion_r1644475098
X-GitHub-Login: Reputable2772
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

~~Alright.~~

~~The option exists as a workaround to the issue #189851.~~

Nevermind, did not reload the page before replying.
