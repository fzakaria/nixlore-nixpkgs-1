From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: un-decimate
Date: Tue, 29 Oct 2024 01:53:59 +0000
Message-ID: <352004.patch.5fe6178b3dbd@nixpkgs.nixlore.dev>
In-Reply-To: <352004@nixpkgs.nixlore.dev>
References: <352004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352004/commits/5fe6178b3dbdbe50a1dbab13902ceaaa2e99f31c
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bunch of issues were found with the decimated steam, particularly around the
use of the new `inlcudeClosures`. Adding gamemode or gamescope to steam's
`extraPackages` would break in odd ways for instance and those appear to be
common patterns.

https://github.com/NixOS/nixpkgs/issues/350598
https://github.com/NixOS/nixpkgs/pull/308097

We definitely want to use something like `includeClosures` in the future but
let's revert back to just listing all deps in order to not have a broken steam
for 24.11.

https://github.com/NixOS/nixpkgs/pull/351928 aims to fix the issues experienced
here but is a breaking change and a bit too close for comfort w.r.t. staging
cycles.

Game specific libraries are disabled by default now though because
pressure-vessel should be able to take care of those before 24.11
releases. (Though you never know with Valve-time...) The flag to restore the
game specific libraries is retained just in case.

This partially reverts a3ccb7f562a93826ad0112adf20dc7f697b7713e
---
 pkgs/by-name/st/steam/package.nix | 158 +++++++++++++++++++++++++++---
 1 file changed, 146 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
index bc727e0ebfc5..63b473b283a2 100644
--- a/pkgs/by-name/st/steam/package.nix
+++ b/pkgs/by-name/st/steam/package.nix
@@ -10,6 +10,7 @@
   extraBwrapArgs ? [ ], # extra arguments to pass to bubblewrap (real default is at usage site)
   extraArgs ? "", # arguments to always pass to steam
   extraEnv ? { }, # Environment variables to pass to Steam
+  withGameSpecificLibraries ? false, # include game specific libraries
 }:
 let
   steamEnv = { name, runScript, passthru ? {}, meta ? {} }:
@@ -17,7 +18,6 @@ let
     inherit name runScript passthru meta;
 
     multiArch = true;
-    includeClosures = true;
 
     # https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#command-line-tools
     targetPkgs = pkgs: with pkgs; [
@@ -45,23 +45,157 @@ let
       '')
     ] ++ extraPkgs pkgs;
 
-    # https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#shared-libraries
     multiPkgs = pkgs: with pkgs; [
-      glibc
-      libxcrypt
+      # These are required by steam with proper errors
+      xorg.libXcomposite
+      xorg.libXtst
+      xorg.libXrandr
+      xorg.libXext
+      xorg.libX11
+      xorg.libXfixes
       libGL
+      libva
+      pipewire
+
+      # steamwebhelper
+      harfbuzz
+      libthai
+      pango
+
+      lsof # friends options won't display "Launch Game" without it
+      file # called by steam's setup.sh
+
+      # dependencies for mesa drivers, needed inside pressure-vessel
+      mesa.llvmPackages.llvm.lib
+      vulkan-loader
+      expat
+      wayland
+      xorg.libxcb
+      xorg.libXdamage
+      xorg.libxshmfence
+      xorg.libXxf86vm
+      elfutils
+
+      # Without these it silently fails
+      xorg.libXinerama
+      xorg.libXcursor
+      xorg.libXrender
+      xorg.libXScrnSaver
+      xorg.libXi
+      xorg.libSM
+      xorg.libICE
+      curl
+      nspr
+      nss
+      cups
+      libcap
+      SDL2
+      libusb1
+      dbus-glib
+      gsettings-desktop-schemas
+      ffmpeg
+      libudev0-shim
 
+      # Verified games requirements
+      fontconfig
+      freetype
+      xorg.libXt
+      xorg.libXmu
+      libogg
+      libvorbis
+      SDL
+      SDL2_image
+      glew110
       libdrm
-      mesa  # for libgbm
+      libidn
+      tbb
+      zlib
+
+      # SteamVR
       udev
-      libudev0-shim
-      libva
-      vulkan-loader
+      dbus
+
+      # Other things from runtime
+      glib
+      gtk2
+      bzip2
+      flac
+      libglut
+      libjpeg
+      libpng
+      libpng12
+      libsamplerate
+      libmikmod
+      libtheora
+      libtiff
+      pixman
+      speex
+      SDL_image
+      SDL_ttf
+      SDL_mixer
+      SDL2_ttf
+      SDL2_mixer
+      libappindicator-gtk2
+      libdbusmenu-gtk2
+      libindicator-gtk2
+      libcaca
+      libcanberra
+      libgcrypt
+      libunwind
+      libvpx
+      librsvg
+      xorg.libXft
+      libvdpau
+
+      # required by coreutils stuff to run correctly
+      # Steam ends up with LD_LIBRARY_PATH=/usr/lib:<bunch of runtime stuff>:<etc>
+      # which overrides DT_RUNPATH in our binaries, so it tries to dynload the
+      # very old versions of stuff from the runtime.
+      # FIXME: how do we even fix this correctly
+      attr
+      # same thing, but for Xwayland (usually via gamescope), already in the closure
+      libkrb5
+      keyutils
+    ] ++ lib.optionals withGameSpecificLibraries [
+      # Not formally in runtime but needed by some games
+      at-spi2-atk
+      at-spi2-core   # CrossCode
+      gst_all_1.gstreamer
+      gst_all_1.gst-plugins-ugly
+      gst_all_1.gst-plugins-base
+      json-glib # paradox launcher (Stellaris)
+      libxkbcommon # paradox launcher
+      libvorbis # Dead Cells
+      libxcrypt # Alien Isolation, XCOM 2, Company of Heroes 2
+      mono
+      ncurses # Crusader Kings III
+      openssl
+      xorg.xkeyboardconfig
+      xorg.libpciaccess
+      xorg.libXScrnSaver # Dead Cells
+      icu # dotnet runtime, e.g. Stardew Valley
+
+      # screeps dependencies
+      gtk3
+      zlib
+      atk
+      cairo
+      gdk-pixbuf
+
+      # Prison Architect
+      libGLU
+      libuuid
+      libbsd
+      alsa-lib
 
-      networkmanager  # not documented, used for network status things in Big Picture
-                      # FIXME: figure out how to only build libnm?
-      libcap  # not documented, required by srt-bwrap
-    ] ++ extraLibraries pkgs;
+      # Loop Hero
+      # FIXME: Also requires openssl_1_1, which is EOL. Either find an alternative solution, or remove these dependencies (if not needed by other games)
+      libidn2
+      libpsl
+      nghttp2.lib
+      rtmpdump
+    ]
+    ++ extraLibraries pkgs;
 
     extraInstallCommands = lib.optionalString (steam-unwrapped != null) ''
       ln -s ${steam-unwrapped}/share $out/share
