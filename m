From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: support all openal binary backends
Date: Sat, 27 Jul 2024 16:54:52 +0000
Message-ID: <330394.rc1693989355@nixpkgs.nixlore.dev>
In-Reply-To: <330394.patch.ae25abbadfa8@nixpkgs.nixlore.dev>
References: <330394@nixpkgs.nixlore.dev> <330394.patch.ae25abbadfa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330394#discussion_r1693989355
X-GitHub-Login: Tungsten842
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

I don't think that portaudio should be added, it increases the closure size by 90MB for no added benefit.
