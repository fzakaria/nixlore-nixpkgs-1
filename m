From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.36.0 -> 0.37.1, hyprlandPlugins.hy3: 0.36.0 -> 0.36.0-unstable-2024-03-06
Date: Fri, 22 Mar 2024 18:08:33 +0000
Message-ID: <296446.rc1535998444@nixpkgs.nixlore.dev>
In-Reply-To: <296446.rc1535553474@nixpkgs.nixlore.dev>
References: <296446@nixpkgs.nixlore.dev> <296446.rc1535553474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296446#discussion_r1535998444
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland/default.nix
> @@ -41,16 +42,18 @@
>  }:
>  assert lib.assertMsg (!nvidiaPatches) "The option `nvidiaPatches` has been removed.";
>  assert lib.assertMsg (!enableNvidiaPatches) "The option `enableNvidiaPatches` has been removed.";
> -assert lib.assertMsg (!hidpiXWayland) "The option `hidpiXWayland` has been removed. Please refer https://wiki.hyprland.org/Configuring/XWayland";
> +assert lib.assertMsg (!hidpiXWayland) "The option `hidpiXWayland` has been removed. Please refer https://wiki.hyprland.org/Configuring/XWayland"; let
> +  wlr = wlroots.override { inherit enableXWayland; };

It might cause rebuilds for people not wanting to use XWayland, but I don't see a simpler way of providing an xwayland-free environment.
