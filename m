From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Mon, 11 Nov 2024 17:41:52 +0000
Message-ID: <354936.rc1837010721@nixpkgs.nixlore.dev>
In-Reply-To: <354936.patch.9759ab342835@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev> <354936.patch.9759ab342835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936#discussion_r1837010721
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
> @@ -8,14 +8,79 @@ let
> [...]
>      hash = "sha256-cqyXQNx65eLEumOoSCucNpAqShMhiPqzsKc/GjKKQOA=";
>    };
> +
> +  ffmpegVariant = "barebones";
> +
> +  # https://github.com/NixOS/nixpkgs/pull/354936#issuecomment-2466628369
> +  # https://github.com/jellyfin/jellyfin-ffmpeg/blob/jellyfin/debian/rules
> +  # --enable-gmp # not supported by our ffmpeg drv

Needed for the various forms of encrypted rtmp, so maybe worth adding to our main ffmpeg.
