From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wemeet: init at 3.19.2.400
Date: Tue, 17 Dec 2024 22:38:12 +0000
Message-ID: <360662.rc1889322315@nixpkgs.nixlore.dev>
In-Reply-To: <360662.rc1889318641@nixpkgs.nixlore.dev>
References: <360662@nixpkgs.nixlore.dev> <360662.rc1889318641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360662#discussion_r1889322315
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

Charitably assuming that this is an extremely cursed piece of proprietary software that assumes a *lot* about its environment (and judging that this is Tencent software, it by default is), there's still *so* many things that assume things that don't necessarily exist or should never be necessary to specify:

```
      --set XDG_SESSION_TYPE "x11" \
      --set EGL_PLATFORM "x11" \
```
This shouldn't be necessary, unless the program will self-implode when a Wayland environment is detected. In which case, I wonder if it should be in Nixpkgs at all. I believe just setting `QT_QPA_PLATFORM=xcb` should be enough (unsetting `WAYLAND_DISPLAY` shouldn't be necessary either)
```
      --set LP_NUM_THREADS "2" \
```
What?
```
      --set QT_STYLE_OVERRIDE "fusion" \
```
Not everyone uses Fusion (I use Breeze). What??
```
      --set QT_AUTO_SCREEN_SCALE_FACTOR "1" \
```
This shouldn't be at all necessary. If you want it, you would set it yourself.
```
      --set TZ "Asia/Shanghai" \
      --set LC_ALL "zh_CN.UTF-8"
```
Not everyone lives in China??? And even if one does, one might not necessarily have their locale set to Chinese (Mainland). I sure don't. I can *somewhat* understand if the software misbehaves under a different locale, but the timezone is inexcusable. 
```
      --prefix LD_LIBRARY_PATH : "$out/x11-wayland/1050/lib/${
        selectSystem {
          x86_64-linux = "x86_64-linux-gnu";
          aarch64-linux = "aarch64-linux-gnu";
        }
      }:$out/lib:$out/plugins:$out/resources:$out/translations:${xorg.libXext}/lib:${xorg.libXdamage}/lib:${opencv}/lib:${xorg.libXrandr}/lib" \
```
Where to begin... For starters, the `1050` there sounds like a UID. Which means this will break for any user that doesn't have UID 1050. Second, `lib.makeLibraryPath` exists. Please use that.
```
      --set USER_RUN_DIR "/run/user/$(id -u)" \
      --set FONTCONFIG_DIR "$CONFIG_DIR/fontconfig" \
```
***WHY*** is this at all necessary?
```
      --set KDE_GLOBALS_FILE "$CONFIG_DIR/kdeglobals" \
      --set KDE_ICON_CACHE_FILE "''${XDG_CACHE_HOME:-$HOME/.cache}/icon-cache.kcache" \
```
`kdeglobals`...? What? You can't assume that people are using KDE, right?! Right?! There's no way that Tencent designed a piece of software that relies on KDE *existing and running in the user environment*, right?????

---

In summary, if *all* of the above flags are required for this software to work, then it implies that WeMeet can only work on a KDE Plasma system located in China using the Chinese locale and using the Fusion theme, while using the X11 windowing system with the user ID set to 1050. If all of these preconditions have to be met, then this package has no right to be here. There's something called a VM, if that's necessary.

Oh and uhm, I'm pretty sure we put all the arguments provided to `--set` and the like in single quotes, which makes me think that none of that interpolation nonsense would work either way.
