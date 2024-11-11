From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Mon, 11 Nov 2024 13:50:14 +0000
Message-ID: <354936.rc1836704319@nixpkgs.nixlore.dev>
In-Reply-To: <354936.patch.9759ab342835@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev> <354936.patch.9759ab342835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936#discussion_r1836704319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
> @@ -8,14 +8,79 @@ let
> [...]
>    };
> +
> +  ffmpegVariant = "barebones";
> +
> +  # https://github.com/NixOS/nixpkgs/pull/354936#issuecomment-2466628369
> +  # https://github.com/jellyfin/jellyfin-ffmpeg/blob/jellyfin/debian/rules
> +  # --enable-gmp # not supported by our ffmpeg drv
> +  withDoc = false;

I find the list of things here quite excessive. Maybe we use small and enable the 5 extra things we need?
