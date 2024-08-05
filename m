From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: support all openal binary backends
Date: Mon, 05 Aug 2024 09:13:47 +0000
Message-ID: <330394.rc1703803050@nixpkgs.nixlore.dev>
In-Reply-To: <330394.rc1693989355@nixpkgs.nixlore.dev>
References: <330394@nixpkgs.nixlore.dev> <330394.rc1693989355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330394#discussion_r1703803050
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
> @@ -102,21 +106,29 @@ symlinkJoin {
> [...]
> -
> -          udev # oshi
> +          ## openal
> +          alsa-lib
> +          libjack2
> +          libpulseaudio
> +          pipewire
> +          portaudio

IMO we can merge this by omitting portaudio, as it's redundant when all other backends are present.
