From: "daynardn" <daynardn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libSDL3
Date: Mon, 30 Dec 2024 20:24:10 +0000
Message-ID: <324694.c2565885515@nixpkgs.nixlore.dev>
In-Reply-To: <324694@nixpkgs.nixlore.dev>
References: <324694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324694#issuecomment-2565885515
X-GitHub-Login: daynardn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I at one point had a working flake and now I have the library but I accidentally deleted it :/ . Anyway I managed to compile a default.nix but I'm getting the error

`Couldn't initialize SDL: wayland not available`

When testing with my project (that I know works with the deleted flake version)

```nix
# default.nix
{
  stdenv,
  fetchFromGitHub,
  pkg-config,
  cmake,
  wayland,

  wayland-protocols,
  wayland-scanner,
  alsa-lib,
  libpulseaudio,
  udev,
  vulkan-loader,
  libX11,
  libXcursor,
  libXi,
  libXrandr, # To use the x11 feature
  libxkbcommon,
  libGLU,
  libdrm,
  libffi,
  pipewire,
  libusb1,
  jack2,
  sndio,
  libdecor, # wayland decorations
  libunwind,

  libXScrnSaver,
  ibus, # not sure if needed
  glib,
  dbus,
  libsysprof-capture,
  liburing,
#libgbm, # can be needed by SDL3 but currently only in unstable
}:

let
  unstablePkgs =
    import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz")
      { };
in

stdenv.mkDerivation rec {
  pname = "sdl3";
  version = "3.1.7-dev";
  #src = ./.;
  src = fetchFromGitHub {
    owner = "libsdl-org";
    repo = "SDL";old
    rev = "master";
    hash = "sha256-LQPcpic4iOfMDo9F6jPi4JeRaAC7xyYgNs2QlgMkIoQ=";
  };

  buildInputs = [
    cmake
    pkg-config
    libX11
    pkg-config
    cmake
    wayland
    alsa-lib
    libpulseaudio
    udev
    alsa-lib
    vulkan-loader
    libX11
    libXcursor
    libXi
    libXrandr # To use the x11 feature
    libxkbcommon
    wayland # To use the wayland feature

    wayland-protocols
    wayland-scanner
    libGLU
    libdrm
    libffi
    pipewire
    libusb1
    jack2
    sndio
    libdecor
    libunwind
    unstablePkgs.libgbm

    libXScrnSaver
    ibus
    glib
    dbus
    liburing
    #libsysprof-capture # want to avoid manually definition
  ];

  buildPhase = ''
    cmake . -DCMAKE_INSTALL_PREFIX=$out
    make
  '';

  installPhase = ''
    make install
  '';
}
```

I believe the error is related to this segment of the compilation
```terminal
-- Checking for one of the modules 'dbus-1;dbus'
-- Checking for one of the modules 'ibus-1.0;ibus'
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Checking for one of the modules 'liburing-ffi'
-- Performing Test LIBC_HAS_WORKING_LIBUNWIND
-- Performing Test LIBC_HAS_WORKING_LIBUNWIND - Failed
```
It's missing these libs, I'm unsure what the correct way to solve this is without manually adding every library, which seems unidiomatic. If I'm missing something please let me know.
