From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] godot: disable sowrap
Date: Tue, 22 Apr 2025 18:24:13 +0000
Message-ID: <400897.patch.4db068725809@nixpkgs.nixlore.dev>
In-Reply-To: <400897@nixpkgs.nixlore.dev>
References: <400897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400897/commits/4db0687258093c498e2b913519f46ce14128ab0a
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/common.nix | 104 ++++++++++++++----------
 1 file changed, 61 insertions(+), 43 deletions(-)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index 6d8d178f3a53..e2698c7b6df6 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -7,7 +7,9 @@
   dotnetCorePackages,
   exportTemplatesHash,
   fetchFromGitHub,
+  fetchpatch,
   fontconfig,
+  glib,
   hash,
   installShellFiles,
   lib,
@@ -38,6 +40,7 @@
   vulkan-loader,
   wayland,
   wayland-scanner,
+  withAlsa ? true,
   withDbus ? true,
   withFontconfig ? true,
   withMono ? false,
@@ -145,6 +148,7 @@ let
         debug_symbols = true;
 
         # Options from 'platform/linuxbsd/detect.py'
+        alsa = withAlsa;
         dbus = withDbus; # Use D-Bus to handle screensaver and portal desktop settings
         fontconfig = withFontconfig; # Use fontconfig for system fonts support
         pulseaudio = withPulseaudio; # Use PulseAudio
@@ -157,6 +161,8 @@ let
         module_mono_enabled = withMono;
 
         linkflags = "-Wl,--build-id";
+
+        use_sowrap = false;
       };
 
       enableParallelBuilding = true;
@@ -164,6 +170,11 @@ let
       strictDeps = true;
 
       patches = lib.optionals (lib.versionOlder version "4.4") [
+        (fetchpatch {
+          name = "wayland-header-fix.patch";
+          url = "https://github.com/godotengine/godot/commit/6ce71f0fb0a091cffb6adb4af8ab3f716ad8930b.patch";
+          hash = "sha256-hgAtAtCghF5InyGLdE9M+9PjPS1BWXWGKgIAyeuqkoU=";
+        })
         # Fix a crash in the mono test project build. It no longer seems to
         # happen in 4.4, but an existing fix couldn't be identified.
         ./CSharpLanguage-fix-crash-in-reload_assemblies-after-.patch
@@ -172,6 +183,26 @@ let
       postPatch = ''
         # this stops scons from hiding e.g. NIX_CFLAGS_COMPILE
         perl -pi -e '{ $r += s:(env = Environment\(.*):\1\nenv["ENV"] = os.environ: } END { exit ($r != 1) }' SConstruct
+
+        substituteInPlace thirdparty/glad/egl.c \
+          --replace-fail \
+            'static const char *NAMES[] = {"libEGL.so.1", "libEGL.so"}' \
+            'static const char *NAMES[] = {"${lib.getLib libGL}/lib/libEGL.so"}'
+
+        substituteInPlace thirdparty/glad/gl.c \
+          --replace-fail \
+            'static const char *NAMES[] = {"libGLESv2.so.2", "libGLESv2.so"}' \
+            'static const char *NAMES[] = {"${lib.getLib libGL}/lib/libGLESv2.so"}' \
+
+        substituteInPlace thirdparty/glad/gl{,x}.c \
+          --replace-fail \
+            '"libGL.so.1"' \
+            '"${lib.getLib libGL}/lib/libGL.so"'
+
+        substituteInPlace thirdparty/volk/volk.c \
+          --replace-fail \
+            'dlopen("libvulkan.so.1"' \
+            'dlopen("${lib.getLib vulkan-loader}/lib/libvulkan.so"'
       '';
 
       depsBuildBuild = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
@@ -179,11 +210,39 @@ let
         pkg-config
       ];
 
-      buildInputs = lib.optionals withMono dotnet-sdk.packages;
+      buildInputs =
+        lib.optionals withMono dotnet-sdk.packages
+        ++ lib.optional withAlsa alsa-lib
+        ++ lib.optional (withX11 || withWayland) libxkbcommon
+        ++ lib.optionals withX11 [
+          libX11
+          libXcursor
+          libXext
+          libXfixes
+          libXi
+          libXinerama
+          libXrandr
+          libXrender
+        ]
+        ++ lib.optionals withWayland [
+          # libdecor
+          wayland
+        ]
+        ++ lib.optionals withDbus [
+          dbus
+        ]
+        ++ lib.optionals withFontconfig [
+          fontconfig
+        ]
+        ++ lib.optional withPulseaudio libpulseaudio
+        ++ lib.optionals withSpeechd [
+          speechd-minimal
+          glib
+        ]
+        ++ lib.optional withUdev udev;
 
       nativeBuildInputs =
         [
-          autoPatchelfHook
           installShellFiles
           perl
           pkg-config
@@ -202,39 +261,6 @@ let
         python modules/mono/build_scripts/build_assemblies.py --godot-output-dir bin --precision=${withPrecision}
       '';
 
-      runtimeDependencies =
-        [
-          alsa-lib
-          libGL
-          vulkan-loader
-        ]
-        ++ lib.optionals withX11 [
-          libX11
-          libXcursor
-          libXext
-          libXfixes
-          libXi
-          libXinerama
-          libxkbcommon
-          libXrandr
-          libXrender
-        ]
-        ++ lib.optionals withWayland [
-          libdecor
-          wayland
-        ]
-        ++ lib.optionals withDbus [
-          dbus
-          dbus.lib
-        ]
-        ++ lib.optionals withFontconfig [
-          fontconfig
-          fontconfig.lib
-        ]
-        ++ lib.optionals withPulseaudio [ libpulseaudio ]
-        ++ lib.optionals withSpeechd [ speechd-minimal ]
-        ++ lib.optionals withUdev [ udev ];
-
       installPhase =
         ''
           runHook preInstall
@@ -301,14 +327,6 @@ let
           runHook postInstall
         '';
 
-      # patching $debug can crash patchelf
-      # (https://github.com/NixOS/patchelf/issues/373), so explicitly patch $out
-      dontAutoPatchelf = true;
-
-      postFixup = ''
-        autoPatchelf "$out"
-      '';
-
       passthru =
         {
           inherit updateScript;
