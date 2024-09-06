From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] SDL2: migrate to by-name
Date: Fri, 06 Sep 2024 12:40:04 +0000
Message-ID: <340077.patch.0e41f02fb121@nixpkgs.nixlore.dev>
In-Reply-To: <340077@nixpkgs.nixlore.dev>
References: <340077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340077/commits/0e41f02fb121490e790d7498789de06baebfbaa5
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2/find-headers.patch       |  32 +++
 pkgs/by-name/sd/SDL2/package.nix              | 253 ++++++++++++++++++
 pkgs/by-name/sd/SDL2/setup-hook.sh            |   7 +
 pkgs/development/libraries/SDL2/default.nix   | 253 ------------------
 .../libraries/SDL2/find-headers.patch         |  32 ---
 pkgs/development/libraries/SDL2/setup-hook.sh |   7 -
 pkgs/top-level/all-packages.nix               |   2 -
 7 files changed, 292 insertions(+), 294 deletions(-)
 create mode 100644 pkgs/by-name/sd/SDL2/find-headers.patch
 create mode 100644 pkgs/by-name/sd/SDL2/package.nix
 create mode 100644 pkgs/by-name/sd/SDL2/setup-hook.sh
 delete mode 100644 pkgs/development/libraries/SDL2/default.nix
 delete mode 100644 pkgs/development/libraries/SDL2/find-headers.patch
 delete mode 100644 pkgs/development/libraries/SDL2/setup-hook.sh

diff --git a/pkgs/by-name/sd/SDL2/find-headers.patch b/pkgs/by-name/sd/SDL2/find-headers.patch
new file mode 100644
index 000000000000..8739da91eac1
--- /dev/null
+++ b/pkgs/by-name/sd/SDL2/find-headers.patch
@@ -0,0 +1,32 @@
+diff --git a/sdl2-config.cmake.in b/sdl2-config.cmake.in
+index db864aab9..b94e16043 100644
+--- a/sdl2-config.cmake.in
++++ b/sdl2-config.cmake.in
+@@ -26,7 +26,9 @@ set_and_check(SDL2_EXEC_PREFIX    "${exec_prefix}")
+ set_and_check(SDL2_BINDIR         "${bindir}")
+ set_and_check(SDL2_INCLUDE_DIR    "${includedir}/SDL2")
+ set_and_check(SDL2_LIBDIR         "${libdir}")
+-set(SDL2_INCLUDE_DIRS             "${includedir};${SDL2_INCLUDE_DIR}")
++
++set(SDL2_INCLUDE_DIRS "${includedir};${SDL2_INCLUDE_DIR}" $ENV{SDL2_PATH})
++separate_arguments(SDL2_INCLUDE_DIRS)
+ 
+ set(SDL2_LIBRARIES SDL2::SDL2)
+ set(SDL2_STATIC_LIBRARIES SDL2::SDL2-static)
+diff --git a/sdl2-config.in b/sdl2-config.in
+index f6eca7668..c0cd94590 100644
+--- a/sdl2-config.in
++++ b/sdl2-config.in
+@@ -46,7 +46,11 @@ while test $# -gt 0; do
+       echo @SDL_VERSION@
+       ;;
+     --cflags)
+-      echo -I@includedir@/SDL2 @SDL_CFLAGS@
++      SDL_CFLAGS=""
++      for i in @includedir@/SDL2 $SDL2_PATH; do
++        SDL_CFLAGS="$SDL_CFLAGS -I$i"
++      done
++      echo $SDL_CFLAGS @SDL_CFLAGS@
+       ;;
+ @ENABLE_SHARED_TRUE@    --libs)
+ @ENABLE_SHARED_TRUE@      echo -L@libdir@ @SDL_RLD_FLAGS@ @SDL_LIBS@
diff --git a/pkgs/by-name/sd/SDL2/package.nix b/pkgs/by-name/sd/SDL2/package.nix
new file mode 100644
index 000000000000..e956e778f87b
--- /dev/null
+++ b/pkgs/by-name/sd/SDL2/package.nix
@@ -0,0 +1,253 @@
+{
+  lib,
+  stdenv,
+  config,
+  darwin,
+  fetchFromGitHub,
+  nix-update-script,
+  pkg-config,
+  libGLSupported ? lib.elem stdenv.hostPlatform.system mesa.meta.platforms,
+  openglSupport ? libGLSupported,
+  libGL,
+  alsaSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
+  alsa-lib,
+  x11Support ? !stdenv.hostPlatform.isWindows && !stdenv.hostPlatform.isAndroid,
+  libX11,
+  xorgproto,
+  libICE,
+  libXi,
+  libXScrnSaver,
+  libXcursor,
+  libXinerama,
+  libXext,
+  libXxf86vm,
+  libXrandr,
+  waylandSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  drmSupport ? false,
+  libdrm,
+  mesa,
+  libxkbcommon,
+  dbusSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
+  dbus,
+  udevSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
+  udev,
+  ibusSupport ? false,
+  ibus,
+  libdecorSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
+  libdecor,
+  pipewireSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
+  pipewire, # NOTE: must be built with SDL2 without pipewire support
+  pulseaudioSupport ?
+    config.pulseaudio or stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
+  libpulseaudio,
+  audiofile,
+  libiconv,
+  withStatic ? stdenv.hostPlatform.isMinGW,
+  # passthru.tests
+  testers,
+  guile-sdl2,
+  jazz2,
+  SDL2_ttf,
+  SDL2_net,
+  SDL2_gfx,
+  SDL2_sound,
+  SDL2_mixer,
+  SDL2_image,
+  python3Packages,
+}:
+
+# NOTE: When editing this expression see if the same change applies to
+# SDL expression too
+let
+  inherit (darwin.apple_sdk.frameworks) AudioUnit Cocoa CoreAudio CoreServices ForceFeedback OpenGL;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "SDL2";
+  version = "2.30.6";
+
+  src = fetchFromGitHub {
+    owner = "libsdl-org";
+    repo = "SDL";
+    rev = "release-${finalAttrs.version}";
+    hash = "sha256-ij9/VhSacUaPbMGX1hx2nz0n8b1tDb1PnC7IO9TlNhE=";
+  };
+  dontDisableStatic = if withStatic then 1 else 0;
+  outputs = [
+    "out"
+    "dev"
+  ];
+  outputBin = "dev"; # sdl-config
+
+  patches = [
+    # `sdl2-config --cflags` from Nixpkgs returns include path to just SDL2.
+    # On a normal distro this is enough for includes from all SDL2* packages to work,
+    # but on NixOS they're spread across different paths.
+    # This patch + the setup-hook will ensure that `sdl2-config --cflags` works correctly.
+    ./find-headers.patch
+  ];
+
+  postPatch = ''
+    # Fix running wayland-scanner for the build platform when cross-compiling.
+    # See comment here: https://github.com/libsdl-org/SDL/issues/4860#issuecomment-1119003545
+    substituteInPlace configure \
+      --replace '$(WAYLAND_SCANNER)' 'wayland-scanner'
+  '';
+
+  strictDeps = true;
+
+  depsBuildBuild = [ pkg-config ];
+
+  nativeBuildInputs =
+    [ pkg-config ]
+    ++ lib.optionals waylandSupport [
+      wayland
+      wayland-scanner
+    ];
+
+  dlopenPropagatedBuildInputs =
+    [ ]
+    # Propagated for #include <GLES/gl.h> in SDL_opengles.h.
+    ++ lib.optional (openglSupport && !stdenv.hostPlatform.isDarwin) libGL
+    # Propagated for #include <X11/Xlib.h> and <X11/Xatom.h> in SDL_syswm.h.
+    ++ lib.optionals x11Support [ libX11 ];
+
+  propagatedBuildInputs =
+    lib.optionals x11Support [ xorgproto ] ++ finalAttrs.dlopenPropagatedBuildInputs;
+
+  dlopenBuildInputs =
+    lib.optionals alsaSupport [
+      alsa-lib
+      audiofile
+    ]
+    ++ lib.optional dbusSupport dbus
+    ++ lib.optional libdecorSupport libdecor
+    ++ lib.optional pipewireSupport pipewire
+    ++ lib.optional pulseaudioSupport libpulseaudio
+    ++ lib.optional udevSupport udev
+    ++ lib.optionals waylandSupport [
+      wayland
+      libxkbcommon
+    ]
+    ++ lib.optionals x11Support [
+      libICE
+      libXi
+      libXScrnSaver
+      libXcursor
+      libXinerama
+      libXext
+      libXrandr
+      libXxf86vm
+    ]
+    ++ lib.optionals drmSupport [
+      libdrm
+      mesa
+    ];
+
+  buildInputs =
+    [ libiconv ]
+    ++ finalAttrs.dlopenBuildInputs
+    ++ lib.optional ibusSupport ibus
+    ++ lib.optionals waylandSupport [ wayland-protocols ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      AudioUnit
+      Cocoa
+      CoreAudio
+      CoreServices
+      ForceFeedback
+      OpenGL
+    ];
+
+  enableParallelBuilding = true;
+
+  configureFlags =
+    [ "--disable-oss" ]
+    ++ lib.optional (!x11Support) "--without-x"
+    ++ lib.optional alsaSupport "--with-alsa-prefix=${alsa-lib.out}/lib"
+    ++ lib.optional stdenv.hostPlatform.isWindows "--disable-video-opengles"
+    ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-sdltest";
+
+  # We remove libtool .la files when static libs are requested,
+  # because they make the builds of downstream libs like `SDL_tff`
+  # fail with `cannot find -lXext, `-lXcursor` etc. linker errors
+  # because the `.la` files are not pruned if static libs exist
+  # (see https://github.com/NixOS/nixpkgs/commit/fd97db43bcb05e37f6bb77f363f1e1e239d9de53)
+  # and they also don't carry the necessary `-L` paths of their
+  # X11 dependencies.
+  # For static linking, it is better to rely on `pkg-config` `.pc`
+  # files.
+  postInstall = ''
+    if [ "$dontDisableStatic" -eq "1" ]; then
+      rm $out/lib/*.la
+    else
+      rm $out/lib/*.a
+    fi
+    moveToOutput bin/sdl2-config "$dev"
+  '';
+
+  # SDL is weird in that instead of just dynamically linking with
+  # libraries when you `--enable-*` (or when `configure` finds) them
+  # it `dlopen`s them at runtime. In principle, this means it can
+  # ignore any missing optional dependencies like alsa, pulseaudio,
+  # some x11 libs, wayland, etc if they are missing on the system
+  # and/or work with wide array of versions of said libraries. In
+  # nixpkgs, however, we don't need any of that. Moreover, since we
+  # don't have a global ld-cache we have to stuff all the propagated
+  # libraries into rpath by hand or else some applications that use
+  # SDL API that requires said libraries will fail to start.
+  #
+  # You can grep SDL sources with `grep -rE 'SDL_(NAME|.*_SYM)'` to
+  # list the symbols used in this way.
+  postFixup =
+    let
+      rpath = lib.makeLibraryPath (
+        finalAttrs.dlopenPropagatedBuildInputs ++ finalAttrs.dlopenBuildInputs
+      );
+    in
+    lib.optionalString (stdenv.hostPlatform.extensions.sharedLibrary == ".so") ''
+      for lib in $out/lib/*.so* ; do
+        if ! [[ -L "$lib" ]]; then
+          patchelf --set-rpath "$(patchelf --print-rpath $lib):${rpath}" "$lib"
+        fi
+      done
+    '';
+
+  setupHook = ./setup-hook.sh;
+
+  passthru = {
+    inherit openglSupport;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "release-(.*)"
+      ];
+    };
+    tests = {
+      pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+      inherit
+        guile-sdl2
+        jazz2
+        SDL2_ttf
+        SDL2_net
+        SDL2_gfx
+        SDL2_sound
+        SDL2_mixer
+        SDL2_image
+        ;
+      inherit (python3Packages) pygame pygame-ce pygame-sdl2;
+    };
+  };
+
+  meta = with lib; {
+    description = "Cross-platform multimedia library";
+    mainProgram = "sdl2-config";
+    homepage = "http://www.libsdl.org/";
+    changelog = "https://github.com/libsdl-org/SDL/releases/tag/release-${finalAttrs.version}";
+    license = licenses.zlib;
+    platforms = platforms.all;
+    maintainers = lib.teams.sdl.members;
+    pkgConfigModules = [ "sdl2" ];
+  };
+})
diff --git a/pkgs/by-name/sd/SDL2/setup-hook.sh b/pkgs/by-name/sd/SDL2/setup-hook.sh
new file mode 100644
index 000000000000..0119926491af
--- /dev/null
+++ b/pkgs/by-name/sd/SDL2/setup-hook.sh
@@ -0,0 +1,7 @@
+addSDL2Path () {
+  if [ -e "$1/include/SDL2" ]; then
+    export SDL2_PATH="${SDL2_PATH-}${SDL2_PATH:+ }$1/include/SDL2"
+  fi
+}
+
+addEnvHooks "$hostOffset" addSDL2Path
diff --git a/pkgs/development/libraries/SDL2/default.nix b/pkgs/development/libraries/SDL2/default.nix
deleted file mode 100644
index e956e778f87b..000000000000
--- a/pkgs/development/libraries/SDL2/default.nix
+++ /dev/null
@@ -1,253 +0,0 @@
-{
-  lib,
-  stdenv,
-  config,
-  darwin,
-  fetchFromGitHub,
-  nix-update-script,
-  pkg-config,
-  libGLSupported ? lib.elem stdenv.hostPlatform.system mesa.meta.platforms,
-  openglSupport ? libGLSupported,
-  libGL,
-  alsaSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
-  alsa-lib,
-  x11Support ? !stdenv.hostPlatform.isWindows && !stdenv.hostPlatform.isAndroid,
-  libX11,
-  xorgproto,
-  libICE,
-  libXi,
-  libXScrnSaver,
-  libXcursor,
-  libXinerama,
-  libXext,
-  libXxf86vm,
-  libXrandr,
-  waylandSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
-  wayland,
-  wayland-protocols,
-  wayland-scanner,
-  drmSupport ? false,
-  libdrm,
-  mesa,
-  libxkbcommon,
-  dbusSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
-  dbus,
-  udevSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
-  udev,
-  ibusSupport ? false,
-  ibus,
-  libdecorSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
-  libdecor,
-  pipewireSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
-  pipewire, # NOTE: must be built with SDL2 without pipewire support
-  pulseaudioSupport ?
-    config.pulseaudio or stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
-  libpulseaudio,
-  audiofile,
-  libiconv,
-  withStatic ? stdenv.hostPlatform.isMinGW,
-  # passthru.tests
-  testers,
-  guile-sdl2,
-  jazz2,
-  SDL2_ttf,
-  SDL2_net,
-  SDL2_gfx,
-  SDL2_sound,
-  SDL2_mixer,
-  SDL2_image,
-  python3Packages,
-}:
-
-# NOTE: When editing this expression see if the same change applies to
-# SDL expression too
-let
-  inherit (darwin.apple_sdk.frameworks) AudioUnit Cocoa CoreAudio CoreServices ForceFeedback OpenGL;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "SDL2";
-  version = "2.30.6";
-
-  src = fetchFromGitHub {
-    owner = "libsdl-org";
-    repo = "SDL";
-    rev = "release-${finalAttrs.version}";
-    hash = "sha256-ij9/VhSacUaPbMGX1hx2nz0n8b1tDb1PnC7IO9TlNhE=";
-  };
-  dontDisableStatic = if withStatic then 1 else 0;
-  outputs = [
-    "out"
-    "dev"
-  ];
-  outputBin = "dev"; # sdl-config
-
-  patches = [
-    # `sdl2-config --cflags` from Nixpkgs returns include path to just SDL2.
-    # On a normal distro this is enough for includes from all SDL2* packages to work,
-    # but on NixOS they're spread across different paths.
-    # This patch + the setup-hook will ensure that `sdl2-config --cflags` works correctly.
-    ./find-headers.patch
-  ];
-
-  postPatch = ''
-    # Fix running wayland-scanner for the build platform when cross-compiling.
-    # See comment here: https://github.com/libsdl-org/SDL/issues/4860#issuecomment-1119003545
-    substituteInPlace configure \
-      --replace '$(WAYLAND_SCANNER)' 'wayland-scanner'
-  '';
-
-  strictDeps = true;
-
-  depsBuildBuild = [ pkg-config ];
-
-  nativeBuildInputs =
-    [ pkg-config ]
-    ++ lib.optionals waylandSupport [
-      wayland
-      wayland-scanner
-    ];
-
-  dlopenPropagatedBuildInputs =
-    [ ]
-    # Propagated for #include <GLES/gl.h> in SDL_opengles.h.
-    ++ lib.optional (openglSupport && !stdenv.hostPlatform.isDarwin) libGL
-    # Propagated for #include <X11/Xlib.h> and <X11/Xatom.h> in SDL_syswm.h.
-    ++ lib.optionals x11Support [ libX11 ];
-
-  propagatedBuildInputs =
-    lib.optionals x11Support [ xorgproto ] ++ finalAttrs.dlopenPropagatedBuildInputs;
-
-  dlopenBuildInputs =
-    lib.optionals alsaSupport [
-      alsa-lib
-      audiofile
-    ]
-    ++ lib.optional dbusSupport dbus
-    ++ lib.optional libdecorSupport libdecor
-    ++ lib.optional pipewireSupport pipewire
-    ++ lib.optional pulseaudioSupport libpulseaudio
-    ++ lib.optional udevSupport udev
-    ++ lib.optionals waylandSupport [
-      wayland
-      libxkbcommon
-    ]
-    ++ lib.optionals x11Support [
-      libICE
-      libXi
-      libXScrnSaver
-      libXcursor
-      libXinerama
-      libXext
-      libXrandr
-      libXxf86vm
-    ]
-    ++ lib.optionals drmSupport [
-      libdrm
-      mesa
-    ];
-
-  buildInputs =
-    [ libiconv ]
-    ++ finalAttrs.dlopenBuildInputs
-    ++ lib.optional ibusSupport ibus
-    ++ lib.optionals waylandSupport [ wayland-protocols ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      AudioUnit
-      Cocoa
-      CoreAudio
-      CoreServices
-      ForceFeedback
-      OpenGL
-    ];
-
-  enableParallelBuilding = true;
-
-  configureFlags =
-    [ "--disable-oss" ]
-    ++ lib.optional (!x11Support) "--without-x"
-    ++ lib.optional alsaSupport "--with-alsa-prefix=${alsa-lib.out}/lib"
-    ++ lib.optional stdenv.hostPlatform.isWindows "--disable-video-opengles"
-    ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-sdltest";
-
-  # We remove libtool .la files when static libs are requested,
-  # because they make the builds of downstream libs like `SDL_tff`
-  # fail with `cannot find -lXext, `-lXcursor` etc. linker errors
-  # because the `.la` files are not pruned if static libs exist
-  # (see https://github.com/NixOS/nixpkgs/commit/fd97db43bcb05e37f6bb77f363f1e1e239d9de53)
-  # and they also don't carry the necessary `-L` paths of their
-  # X11 dependencies.
-  # For static linking, it is better to rely on `pkg-config` `.pc`
-  # files.
-  postInstall = ''
-    if [ "$dontDisableStatic" -eq "1" ]; then
-      rm $out/lib/*.la
-    else
-      rm $out/lib/*.a
-    fi
-    moveToOutput bin/sdl2-config "$dev"
-  '';
-
-  # SDL is weird in that instead of just dynamically linking with
-  # libraries when you `--enable-*` (or when `configure` finds) them
-  # it `dlopen`s them at runtime. In principle, this means it can
-  # ignore any missing optional dependencies like alsa, pulseaudio,
-  # some x11 libs, wayland, etc if they are missing on the system
-  # and/or work with wide array of versions of said libraries. In
-  # nixpkgs, however, we don't need any of that. Moreover, since we
-  # don't have a global ld-cache we have to stuff all the propagated
-  # libraries into rpath by hand or else some applications that use
-  # SDL API that requires said libraries will fail to start.
-  #
-  # You can grep SDL sources with `grep -rE 'SDL_(NAME|.*_SYM)'` to
-  # list the symbols used in this way.
-  postFixup =
-    let
-      rpath = lib.makeLibraryPath (
-        finalAttrs.dlopenPropagatedBuildInputs ++ finalAttrs.dlopenBuildInputs
-      );
-    in
-    lib.optionalString (stdenv.hostPlatform.extensions.sharedLibrary == ".so") ''
-      for lib in $out/lib/*.so* ; do
-        if ! [[ -L "$lib" ]]; then
-          patchelf --set-rpath "$(patchelf --print-rpath $lib):${rpath}" "$lib"
-        fi
-      done
-    '';
-
-  setupHook = ./setup-hook.sh;
-
-  passthru = {
-    inherit openglSupport;
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--version-regex"
-        "release-(.*)"
-      ];
-    };
-    tests = {
-      pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
-      inherit
-        guile-sdl2
-        jazz2
-        SDL2_ttf
-        SDL2_net
-        SDL2_gfx
-        SDL2_sound
-        SDL2_mixer
-        SDL2_image
-        ;
-      inherit (python3Packages) pygame pygame-ce pygame-sdl2;
-    };
-  };
-
-  meta = with lib; {
-    description = "Cross-platform multimedia library";
-    mainProgram = "sdl2-config";
-    homepage = "http://www.libsdl.org/";
-    changelog = "https://github.com/libsdl-org/SDL/releases/tag/release-${finalAttrs.version}";
-    license = licenses.zlib;
-    platforms = platforms.all;
-    maintainers = lib.teams.sdl.members;
-    pkgConfigModules = [ "sdl2" ];
-  };
-})
diff --git a/pkgs/development/libraries/SDL2/find-headers.patch b/pkgs/development/libraries/SDL2/find-headers.patch
deleted file mode 100644
index 8739da91eac1..000000000000
--- a/pkgs/development/libraries/SDL2/find-headers.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/sdl2-config.cmake.in b/sdl2-config.cmake.in
-index db864aab9..b94e16043 100644
---- a/sdl2-config.cmake.in
-+++ b/sdl2-config.cmake.in
-@@ -26,7 +26,9 @@ set_and_check(SDL2_EXEC_PREFIX    "${exec_prefix}")
- set_and_check(SDL2_BINDIR         "${bindir}")
- set_and_check(SDL2_INCLUDE_DIR    "${includedir}/SDL2")
- set_and_check(SDL2_LIBDIR         "${libdir}")
--set(SDL2_INCLUDE_DIRS             "${includedir};${SDL2_INCLUDE_DIR}")
-+
-+set(SDL2_INCLUDE_DIRS "${includedir};${SDL2_INCLUDE_DIR}" $ENV{SDL2_PATH})
-+separate_arguments(SDL2_INCLUDE_DIRS)
- 
- set(SDL2_LIBRARIES SDL2::SDL2)
- set(SDL2_STATIC_LIBRARIES SDL2::SDL2-static)
-diff --git a/sdl2-config.in b/sdl2-config.in
-index f6eca7668..c0cd94590 100644
---- a/sdl2-config.in
-+++ b/sdl2-config.in
-@@ -46,7 +46,11 @@ while test $# -gt 0; do
-       echo @SDL_VERSION@
-       ;;
-     --cflags)
--      echo -I@includedir@/SDL2 @SDL_CFLAGS@
-+      SDL_CFLAGS=""
-+      for i in @includedir@/SDL2 $SDL2_PATH; do
-+        SDL_CFLAGS="$SDL_CFLAGS -I$i"
-+      done
-+      echo $SDL_CFLAGS @SDL_CFLAGS@
-       ;;
- @ENABLE_SHARED_TRUE@    --libs)
- @ENABLE_SHARED_TRUE@      echo -L@libdir@ @SDL_RLD_FLAGS@ @SDL_LIBS@
diff --git a/pkgs/development/libraries/SDL2/setup-hook.sh b/pkgs/development/libraries/SDL2/setup-hook.sh
deleted file mode 100644
index 0119926491af..000000000000
--- a/pkgs/development/libraries/SDL2/setup-hook.sh
+++ /dev/null
@@ -1,7 +0,0 @@
-addSDL2Path () {
-  if [ -e "$1/include/SDL2" ]; then
-    export SDL2_PATH="${SDL2_PATH-}${SDL2_PATH:+ }$1/include/SDL2"
-  fi
-}
-
-addEnvHooks "$hostOffset" addSDL2Path
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d67285bcc1cd..8f97ac92ba88 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10938,8 +10938,6 @@ with pkgs;
 
   SDL = SDL1;
 
-  SDL2 = callPackage ../development/libraries/SDL2 { };
-
   sdr-j-fm = libsForQt5.callPackage ../applications/radio/sdr-j-fm { };
 
   sdrpp = callPackage ../applications/radio/sdrpp {
