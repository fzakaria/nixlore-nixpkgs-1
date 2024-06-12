From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprland: 0.40.0-unstable-2024-05-05 -> 0.41.1; hyprwayland-scanner: 0.3.4 -> 0.3.10; hyprlandPlugins.hy3: 0.40.0 -> 0.41.0; hyprutils: init at 0.1.2
Date: Wed, 12 Jun 2024 14:17:56 +0000
Message-ID: <319131.rc1636563496@nixpkgs.nixlore.dev>
In-Reply-To: <319131.rc1636364128@nixpkgs.nixlore.dev>
References: <319131@nixpkgs.nixlore.dev> <319131.rc1636364128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319131#discussion_r1636563496
X-GitHub-Login: fufexan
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

@leiserfg I've tried in a repl
```nix
nix-repl> src = fetchFromGitHub {owner = "hyprwm"; repo = "hyprland"; rev = "v0.41.0"; hash = "sha256-iX/l3UT8iXu8psu2UirFX11Yg2zYwpgzoXB32oM3N3U="; fetchSubmodules = true; leaveDotGit = true;}
nix-repl> :b src
nix-repl> src.<tab>
```
Nothing about dates is shown.
