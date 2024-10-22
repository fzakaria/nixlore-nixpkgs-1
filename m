From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix indentation in strings
Date: Tue, 22 Oct 2024 17:53:28 +0000
Message-ID: <350296.rc1811153874@nixpkgs.nixlore.dev>
In-Reply-To: <350296.patch.68927918d0ff@nixpkgs.nixlore.dev>
References: <350296@nixpkgs.nixlore.dev> <350296.patch.68927918d0ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350296#discussion_r1811153874
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -189,10 +189,10 @@ stdenv.mkDerivation {
> [...]
>          ${lib.optionalString stdenv.hostPlatform.isLinux "--suffix PATH : ${lib.makeBinPath [zenity]}"} \
>          --suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath [libpulseaudio alsa-lib libjack2]} \
> -        --set ALSA_PLUGIN_DIR ${alsa-plugins}/lib/alsa-lib/'' + lib.optionalString enableWayland '' \
> -        --set SDL_VIDEODRIVER wayland \
> -        --set SDL_VIDEO_WAYLAND_WMCLASS Mindustry
> -      '' + ''
> +        --set ALSA_PLUGIN_DIR ${alsa-plugins}/lib/alsa-lib/ ${lib.optionalString enableWayland ''
> +          --set SDL_VIDEODRIVER wayland \

This will not have correct indentation either. Maybe something like:

```suggestion
        --set ALSA_PLUGIN_DIR ${alsa-plugins}/lib/alsa-lib/${lib.optionalString enableWayland ''
        \
          --set SDL_VIDEODRIVER wayland \
```

Though it probably does not matter.
