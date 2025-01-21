From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: Fix factorio#113202
Date: Tue, 21 Jan 2025 06:12:22 +0000
Message-ID: <375414.rc1923123937@nixpkgs.nixlore.dev>
In-Reply-To: <375414.patch.494724bc80c8@nixpkgs.nixlore.dev>
References: <375414@nixpkgs.nixlore.dev> <375414.patch.494724bc80c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375414#discussion_r1923123937
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
> @@ -89,6 +89,10 @@ let
>        export LIBVA_DRIVERS_PATH=/run/opengl-driver/lib/dri:/run/opengl-driver-32/lib/dri
>        export VDPAU_DRIVER_PATH=/run/opengl-driver/lib/vdpau:/run/opengl-driver-32/lib/vdpau
>  
> +      # This is needed on KDE Plasma + Wayland + SDL 2 Stable to find the cursors properly. Already fixed in SDL3 (cursor-shape-v1) and in Gnome.
> +      # https://forums.factorio.com/113202
> +      export XCURSOR_PATH=$(readlink -f /run/current-system/sw)/share/icons

Is the `readlink` necessary? Can we point it directly to the symlinked path?
