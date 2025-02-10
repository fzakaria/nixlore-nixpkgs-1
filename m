From: "leguteape" <leguteape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: umu-launcher
Date: Mon, 10 Feb 2025 11:05:48 +0000
Message-ID: <297662.c2647656699@nixpkgs.nixlore.dev>
In-Reply-To: <297662@nixpkgs.nixlore.dev>
References: <297662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297662#issuecomment-2647656699
X-GitHub-Login: leguteape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey guys. Thank you all for your work on this. However, I was still encountering issues while running two of my games: one complained about the DirectX driver not being initializable and the other about the OpenGL driver having the wrong ELF class.

I looked into it a bit further, specifically I looked at the `steam` FHS env and iteratively added a few elements from it into `umu-launcher`'s FHS env, and I found that adding most of the `profile` section from `steam`'s FHS env seems to solve these issues.
```nix
profile = ''
  # prevents log spam from SteamRT GTK trying to load host GIO modules
  unset GIO_EXTRA_MODULES

  # udev event notifications don't work reliably inside containers.
  # SDL2 already tries to automatically detect flatpak and pressure-vessel
  # and falls back to inotify-based discovery [1]. We make SDL2 do the
  # same by telling it explicitly.
  #
  # [1] <https://github.com/libsdl-org/SDL/commit/8e2746cfb6e1f1a1da5088241a1440fd2535e321>
  export SDL_JOYSTICK_DISABLE_UDEV=1

  # This is needed for IME (e.g. iBus, fcitx5) to function correctly on non-CJK locales
  # https://github.com/ValveSoftware/steam-for-linux/issues/781#issuecomment-2004757379
  export GTK_IM_MODULE='xim'

  # See https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#graphics-driver
  export LIBGL_DRIVERS_PATH=/run/opengl-driver/lib/dri:/run/opengl-driver-32/lib/dri
  export __EGL_VENDOR_LIBRARY_DIRS=/run/opengl-driver/share/glvnd/egl_vendor.d:/run/opengl-driver-32/share/glvnd/egl_vendor.d
  export LIBVA_DRIVERS_PATH=/run/opengl-driver/lib/dri:/run/opengl-driver-32/lib/dri
  export VDPAU_DRIVER_PATH=/run/opengl-driver/lib/vdpau:/run/opengl-driver-32/lib/vdpau
''
```
I'm pretty sure the essential bits here are just the `*_DRIVERS_PATH` and `__EGL_VENDOR_LIBRARY_DIRS` variables but I've found that adding the `unset GIO_EXTRA_MODULES` reduces log spam about `dconf` (exactly as indicated by the comment) and `export SDL_JOYSTICK_DISABLE_UDEV=1` helps with one of my games not launching while the gamepad is plugged in. I'm not sure what `export GTK_IM_MODULE='xim'` does, though.
