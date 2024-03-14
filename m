From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ffmpeg: make version a regular parameter and use callPackage pattern
Date: Thu, 14 Mar 2024 03:39:28 +0000
Message-ID: <295691.rc1524161161@nixpkgs.nixlore.dev>
In-Reply-To: <295691.rc1523833112@nixpkgs.nixlore.dev>
References: <295691@nixpkgs.nixlore.dev> <295691.rc1523833112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295691#discussion_r1524161161
X-GitHub-Login: Atemu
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

Indeed but I diffed the closures and the buildInput was included before. I had assumed it may have backported the patches and done something with it but it's more likely that the buildInput ended up there erroneously.
