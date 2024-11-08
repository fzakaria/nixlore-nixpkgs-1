From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Update LXQt to version 2.1.0
Date: Fri, 08 Nov 2024 02:59:58 +0000
Message-ID: <354205.rc1833635375@nixpkgs.nixlore.dev>
In-Reply-To: <354205.rc1833615712@nixpkgs.nixlore.dev>
References: <354205@nixpkgs.nixlore.dev> <354205.rc1833615712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354205#discussion_r1833635375
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix b/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    qttools
> +  ];
> +
> +  buildInputs = [
> +    kwindowsystem
> +    liblxqt
> +    libqtxdg
> +    qtsvg

Without qtsvg, one gets this error:
```
CMake Error at /nix/store/irwcgpm8csj7br49jih6kdpqkaqya3vf-cmake-3.30.4/share/cmake-3.30/Modules/CMakeFindDependencyMacro.cmake:76 (find_package):
  By not providing "FindQt6Svg.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "Qt6Svg", but
  CMake did not find one.

  Could not find a package configuration file provided by "Qt6Svg" with any
  of the following names:

    Qt6SvgConfig.cmake
    qt6svg-config.cmake

  Add the installation prefix of "Qt6Svg" to CMAKE_PREFIX_PATH or set
  "Qt6Svg_DIR" to a directory containing one of the above files.  If "Qt6Svg"
  provides a separate development package or SDK, be sure it has been
  installed.
```
