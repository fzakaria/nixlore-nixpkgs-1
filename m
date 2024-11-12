From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Tue, 12 Nov 2024 01:50:48 +0000
Message-ID: <354936.rc1837378209@nixpkgs.nixlore.dev>
In-Reply-To: <354936.rc1836704319@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev> <354936.rc1836704319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936#discussion_r1837378209
X-GitHub-Login: Atemu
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

The intention is to mirror the upstream config. I'll add a comment explaining this.
