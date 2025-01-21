From: "riking" <riking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: Fix factorio#113202
Date: Tue, 21 Jan 2025 07:52:01 +0000
Message-ID: <375414.rc1923218306@nixpkgs.nixlore.dev>
In-Reply-To: <375414.rc1923123937@nixpkgs.nixlore.dev>
References: <375414@nixpkgs.nixlore.dev> <375414.rc1923123937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375414#discussion_r1923218306
X-GitHub-Login: riking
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

My current understanding is that the readlink needs to happen before the game is launched into the FHS wrapped environment, because it sees a different `/run` but the same `/nix`.

I would welcome help figuring out what would work here to not need the readlink.

Just tested and setting it directly `XCURSOR_PATH=/run/current-system/sw/share/icons %command%` makes the bug return:
![image](https://github.com/user-attachments/assets/1f565f11-62ab-40ac-9338-a521268858db)

While using the `.override` steam with no launch options works properly:
![image](https://github.com/user-attachments/assets/275a5f09-a89b-4259-8b1b-52da4ccdfef2)
