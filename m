From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: init at 3.1.8
Date: Thu, 12 Dec 2024 20:22:58 +0000
Message-ID: <326699.rc1882835632@nixpkgs.nixlore.dev>
In-Reply-To: <326699.rc1882761991@nixpkgs.nixlore.dev>
References: <326699@nixpkgs.nixlore.dev> <326699.rc1882761991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326699#discussion_r1882835632
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -0,0 +1,221 @@
> [...]
> +  wayland-scanner,
> +  xorg,
> +  zenity,
> +  alsaSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
> +  dbusSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
> +  drmSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
> +  ibusSupport ? stdenv.hostPlatform.isUnix && !stdenv.hostPlatform.isDarwin,
> +  jackSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,

Doesn't cross-compile in general, though the issues don't seem to be in this derivation at least.

Android:

```
error: Package ‘glu-9.0.3’ in /home/puna/.cache/nixpkgs-review/pr-326699/nixpkgs/pkgs/by-name/me/mesa_glu/package.nix:56 is marked as broken, refusing to evaluate.
```

`libGLU` -> `gst-plugins-bad` -> `gtk4` -> `ibus` -> `sdl3`

---

Regular aarch64-linux:

```
CMake Error at CMakeLists.txt:4 (find_package):
  Could not find a package configuration file provided by "ECM" (requested
  version 0.0.11) with any of the following names:
```

`xcb-imdkit` -> `fcitx5` -> `sdl3`

#364712 will fix `extra-cmake-modules` being in the wrong `*[bB]uildInputs`. Then it's "just" stuck on borked Qt cross-compilation at least…
