From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: init at 3.1.8
Date: Sun, 03 Nov 2024 22:35:16 +0000
Message-ID: <326699.c2453602362@nixpkgs.nixlore.dev>
In-Reply-To: <326699@nixpkgs.nixlore.dev>
References: <326699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326699#issuecomment-2453602362
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some changes needed to make it work with wayland:
* `wayland-scanner` is a build time dependency, it's not needed at runtime
* `libxkbcommon` is not needed by X11 since it has its own XKB implementation, but it's needed by wayland
* `SDL_ShowMessageBox` fails with `posix_spawn() failed: No such file or directory` if it doesn't find `zenity` in the PATH, we should patch it to point to the store path

Patch with the above changes
```diff
diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index cff003e1802f..505272cca80e 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -28,6 +28,7 @@
   wayland,
   wayland-scanner,
   xorg,
+  zenity,
   alsaSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
   dbusSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
   drmSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
@@ -68,10 +69,11 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     validatePkgConfig
-  ];
+  ] ++ lib.optional waylandSupport wayland-scanner;
 
   buildInputs =
     finalAttrs.dlopenBuildInputs
+    ++ lib.optional waylandSupport zenity
     ++ lib.optionals ibusSupport [
       fcitx5
       ibus
@@ -106,10 +108,9 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional sndioSupport sndio
     ++ lib.optionals waylandSupport [
       wayland
-      wayland-scanner
+      libxkbcommon
     ]
     ++ lib.optionals x11Support [
-      libxkbcommon
       xorg.libX11
       xorg.libXScrnSaver
       xorg.libXcursor
@@ -125,6 +126,11 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optional (openglSupport && !stdenv.hostPlatform.isDarwin) libGL
     ++ lib.optional x11Support xorg.libX11;
 
+  postPatch = lib.optionalString waylandSupport ''
+    substituteInPlace src/video/wayland/SDL_waylandmessagebox.c \
+      --replace-fail '"zenity"' '"${zenity}/bin/zenity"'
+  '';
+
   cmakeFlags = [
     (lib.cmakeBool "SDL_ALSA" alsaSupport)
     (lib.cmakeBool "SDL_DBUS" dbusSupport)
```
