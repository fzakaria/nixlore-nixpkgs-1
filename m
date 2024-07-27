From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: support all openal binary backends
Date: Sat, 27 Jul 2024 19:50:22 +0000
Message-ID: <330394.rc1694010034@nixpkgs.nixlore.dev>
In-Reply-To: <330394.rc1693989355@nixpkgs.nixlore.dev>
References: <330394@nixpkgs.nixlore.dev> <330394.rc1693989355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330394#discussion_r1694010034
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

I agree, PipeWire, Pulse and ALSA should be all we need realistically. If people want to use JACK, they can just add it using an override
