From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ffmpeg: make version a regular parameter and use callPackage pattern
Date: Wed, 13 Mar 2024 19:48:16 +0000
Message-ID: <295691.rc1523833112@nixpkgs.nixlore.dev>
In-Reply-To: <295691.patch.bb22f338b62f@nixpkgs.nixlore.dev>
References: <295691@nixpkgs.nixlore.dev> <295691.patch.bb22f338b62f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295691#discussion_r1523833112
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
> @@ -3,17 +3,25 @@
> [...]
>      repo = "jellyfin-ffmpeg";
>      rev = "v${version}";
>      hash = "sha256-UINiXO61nB/AL0HJJy7G7emujakk/mQv81aUioyJz0Y=";
>    };
>  
> +  # Enabled despite the lower ABI
> +  withHarfbuzz = true;
> +  withAribcaption = true;

This doesn't work currently, as the enable string gets filtered out for versions below `6.1`
