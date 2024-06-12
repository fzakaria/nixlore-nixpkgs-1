From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprland: 0.40.0-unstable-2024-05-05 -> 0.41.1; hyprwayland-scanner: 0.3.4 -> 0.3.10; hyprlandPlugins.hy3: 0.40.0 -> 0.41.0; hyprutils: init at 0.1.2
Date: Wed, 12 Jun 2024 13:26:11 +0000
Message-ID: <319131.rc1636463118@nixpkgs.nixlore.dev>
In-Reply-To: <319131.rc1636364128@nixpkgs.nixlore.dev>
References: <319131@nixpkgs.nixlore.dev> <319131.rc1636364128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319131#discussion_r1636463118
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland/default.nix
> @@ -53,41 +56,46 @@ assert lib.assertMsg (!hidpiXWayland) "The option `hidpiXWayland` has been remov
> [...]
>      sed -i "s#/usr#$out#" src/render/OpenGL.cpp
> +
> +    # Remove extra @PREFIX@ to fix pkg-config paths
> +    sed -i "s#@PREFIX@/##g" hyprland.pc.in
>    '';
>  
>    # used by version.sh
> -  DATE = "2024-05-05";

I thought that was for just unstable git Hyprland?

Is there a way to do automate it, perhaps on the source side, a file to fetch which contains the date?
