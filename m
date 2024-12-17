From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wemeet: init at 3.19.2.400
Date: Tue, 17 Dec 2024 23:47:18 +0000
Message-ID: <360662.rc1889387435@nixpkgs.nixlore.dev>
In-Reply-To: <360662.rc1889318641@nixpkgs.nixlore.dev>
References: <360662@nixpkgs.nixlore.dev> <360662.rc1889318641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360662#discussion_r1889387435
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,259 @@
> [...]
> +      --prefix LD_PRELOAD : "${libwemeetwrap}/lib/libwemeetwrap.so:${wemeet-wayland-screenshare}/lib/wemeet/libhook.so" \
> +      --set USER_RUN_DIR "/run/user/$(id -u)" \
> +      --set FONTCONFIG_DIR "$CONFIG_DIR/fontconfig" \
> +      --set KDE_GLOBALS_FILE "$CONFIG_DIR/kdeglobals" \
> +      --set LD_PRELOAD_WRAP "$LD_PRELOAD:${libwemeetwrap}/lib/libwemeetwrap.so" \
> +      --set CONFIG_DIR "''${XDG_CONFIG_HOME:-$HOME/.config}" \
> +      --set KDE_ICON_CACHE_FILE "''${XDG_CACHE_HOME:-$HOME/.cache}/icon-cache.kcache" \
> +      --set WEMEET_APP_DIR "''${XDG_DATA_HOME:-$HOME/.local/share}/wemeetapp"

I think I might not be making myself sufficiently clear here. I don't need to see all these scripts — you do — and you have to plough through them to give the user sensible, minimal flags that make the package work. Stop trying to defend that waterfall of flags by citing upstream scripts and instead try to experiment with what these flags all do — once you do, you'll realize what is actually relevant or not.
