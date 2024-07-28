From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: support all openal binary backends
Date: Sun, 28 Jul 2024 06:54:51 +0000
Message-ID: <330394.rc1694120871@nixpkgs.nixlore.dev>
In-Reply-To: <330394.rc1693989355@nixpkgs.nixlore.dev>
References: <330394@nixpkgs.nixlore.dev> <330394.rc1693989355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330394#discussion_r1694120871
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

PortAudio is completely redundant if you already have the other backends. It is just a portable audio library that uses ALSA, JACK, OSS or Pulse on Linux anyway. On macOS it just uses CoreAudio too, so it is really completely redundant if you already have support for other OpenAL backends.

I guess it's arguable if enough people use JACK in 2024 to warrant shipping it with Prism Launcher (I'd like to see prior precedent for this)

Adding support for all backends supported by OpenAL feels like a solution in search of a problem. I'd even say it's arguable if we should add PipeWire either, as most versions of the game will not even support PipeWire.

Edit: obviously removing PipeWire would surpress a warning message in newer versions of the game but it will most likely not impact functionality for most desktop users, especially as many other applications use (PipeWire-)Pulse over PipeWire too.
