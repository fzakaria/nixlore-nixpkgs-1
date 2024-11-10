From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] projectm: move to projectm_3
Date: Sun, 10 Nov 2024 20:51:54 +0000
Message-ID: <355064.patch.911ba28adb7b@nixpkgs.nixlore.dev>
In-Reply-To: <355064@nixpkgs.nixlore.dev>
References: <355064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355064/commits/911ba28adb7b2de1e55f1c6fcf5c6b7198596ced
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ProjectM 4 was split into libprojectm and projectm-sdl
---
 .../applications/audio/clementine/default.nix |  4 +-
 pkgs/applications/audio/projectm/default.nix  | 68 -------------------
 .../applications/audio/projectm_3/default.nix | 68 +++++++++++++++++++
 .../addons/visualization-projectm/default.nix |  4 +-
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 +-
 6 files changed, 74 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/applications/audio/projectm/default.nix
 create mode 100644 pkgs/applications/audio/projectm_3/default.nix

diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
index 2422511f1275..9ffdd2ebb204 100644
--- a/pkgs/applications/audio/clementine/default.nix
+++ b/pkgs/applications/audio/clementine/default.nix
@@ -24,7 +24,7 @@
   gvfs,
   libcdio,
   pcre,
-  projectm,
+  projectm_3,
   protobuf,
   qca-qt5,
   pkg-config,
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
       liblastfm
       libpulseaudio
       pcre
-      projectm
+      projectm_3
       protobuf
       qca-qt5
       qjson
diff --git a/pkgs/applications/audio/projectm/default.nix b/pkgs/applications/audio/projectm/default.nix
deleted file mode 100644
index 09db5ad83393..000000000000
--- a/pkgs/applications/audio/projectm/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  stdenv,
-  mkDerivation,
-  lib,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  SDL2,
-  qtdeclarative,
-  libpulseaudio,
-  glm,
-  which,
-}:
-
-mkDerivation rec {
-  pname = "projectm";
-  version = "3.1.12";
-
-  src = fetchFromGitHub {
-    owner = "projectM-visualizer";
-    repo = "projectM";
-    rev = "v${version}";
-    sha256 = "sha256-oEfOx93JyR94II5NkUCvMwqxuV7ktpOHZ8PNMLCiqDw=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-    which
-  ];
-
-  buildInputs = [
-    SDL2
-    qtdeclarative
-    libpulseaudio
-    glm
-  ];
-
-  configureFlags = [
-    "--enable-qt"
-    "--enable-sdl"
-  ];
-
-  fixupPhase =
-    lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-      # NOTE: 2019-10-05: Upstream inserts the src path buring build into ELF rpath, so must delete it out
-      # upstream report: https://github.com/projectM-visualizer/projectm/issues/245
-      for entry in $out/bin/* ; do
-        patchelf --set-rpath "$(patchelf --print-rpath $entry | tr ':' '\n' | grep -v 'src/libprojectM' | tr '\n' ':')" "$entry"
-      done
-    ''
-    + ''
-      wrapQtApp $out/bin/projectM-pulseaudio
-      rm $out/bin/projectM-unittest
-    '';
-
-  meta = {
-    homepage = "https://github.com/projectM-visualizer/projectm";
-    description = "Cross-platform Milkdrop-compatible music visualizer";
-    license = lib.licenses.lgpl21;
-    platforms = lib.platforms.unix;
-    maintainers = [ ];
-    longDescription = ''
-      The open-source project that reimplements the esteemed Winamp Milkdrop by Geiss in a more modern, cross-platform reusable library.
-      Read an audio input and produces mesmerizing visuals, detecting tempo, and rendering advanced equations into a limitless array of user-contributed visualizations.
-    '';
-  };
-}
diff --git a/pkgs/applications/audio/projectm_3/default.nix b/pkgs/applications/audio/projectm_3/default.nix
new file mode 100644
index 000000000000..09db5ad83393
--- /dev/null
+++ b/pkgs/applications/audio/projectm_3/default.nix
@@ -0,0 +1,68 @@
+{
+  stdenv,
+  mkDerivation,
+  lib,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  SDL2,
+  qtdeclarative,
+  libpulseaudio,
+  glm,
+  which,
+}:
+
+mkDerivation rec {
+  pname = "projectm";
+  version = "3.1.12";
+
+  src = fetchFromGitHub {
+    owner = "projectM-visualizer";
+    repo = "projectM";
+    rev = "v${version}";
+    sha256 = "sha256-oEfOx93JyR94II5NkUCvMwqxuV7ktpOHZ8PNMLCiqDw=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+    which
+  ];
+
+  buildInputs = [
+    SDL2
+    qtdeclarative
+    libpulseaudio
+    glm
+  ];
+
+  configureFlags = [
+    "--enable-qt"
+    "--enable-sdl"
+  ];
+
+  fixupPhase =
+    lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      # NOTE: 2019-10-05: Upstream inserts the src path buring build into ELF rpath, so must delete it out
+      # upstream report: https://github.com/projectM-visualizer/projectm/issues/245
+      for entry in $out/bin/* ; do
+        patchelf --set-rpath "$(patchelf --print-rpath $entry | tr ':' '\n' | grep -v 'src/libprojectM' | tr '\n' ':')" "$entry"
+      done
+    ''
+    + ''
+      wrapQtApp $out/bin/projectM-pulseaudio
+      rm $out/bin/projectM-unittest
+    '';
+
+  meta = {
+    homepage = "https://github.com/projectM-visualizer/projectm";
+    description = "Cross-platform Milkdrop-compatible music visualizer";
+    license = lib.licenses.lgpl21;
+    platforms = lib.platforms.unix;
+    maintainers = [ ];
+    longDescription = ''
+      The open-source project that reimplements the esteemed Winamp Milkdrop by Geiss in a more modern, cross-platform reusable library.
+      Read an audio input and produces mesmerizing visuals, detecting tempo, and rendering advanced equations into a limitless array of user-contributed visualizations.
+    '';
+  };
+}
diff --git a/pkgs/applications/video/kodi/addons/visualization-projectm/default.nix b/pkgs/applications/video/kodi/addons/visualization-projectm/default.nix
index bd103adb090c..03a838dcc1b5 100644
--- a/pkgs/applications/video/kodi/addons/visualization-projectm/default.nix
+++ b/pkgs/applications/video/kodi/addons/visualization-projectm/default.nix
@@ -1,4 +1,4 @@
-{ lib, rel, buildKodiBinaryAddon, fetchFromGitHub, pkg-config, glm, libGL, projectm }:
+{ lib, rel, buildKodiBinaryAddon, fetchFromGitHub, pkg-config, glm, libGL, projectm_3 }:
 
 buildKodiBinaryAddon rec {
   pname = "visualization-projectm";
@@ -12,7 +12,7 @@ buildKodiBinaryAddon rec {
     hash = "sha256-J3RtVl+hO8DspLyF2KAVMLDIJBiEb0bKosKhJyKy9hk=";
   };
 
-  extraBuildInputs = [ pkg-config libGL projectm ];
+  extraBuildInputs = [ pkg-config libGL projectm_3 ];
 
   propagatedBuildInputs = [ glm ];
   meta = with lib; {
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 76be3c4173d4..130bf016d017 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1182,6 +1182,7 @@ mapAliases {
   poac = cabinpkg; # Added 2025-01-22
   poretools = throw "poretools has been removed from nixpkgs, as it was broken and unmaintained"; # Added 2024-06-03
   powerdns = pdns; # Added 2022-03-28
+  projectm = throw "Since version 4, 'projectm' has been split into 'libprojectm' (the library) and 'projectm-sdl-cpp' (the SDL2 frontend). ProjectM 3 has been moved to 'projectm_3'"; # Added 2024-11-10
 
   # postgresql plugins
   cstore_fdw = postgresqlPackages.cstore_fdw;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d787cf1f43a..b140c98bdd98 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4688,7 +4688,7 @@ with pkgs;
     jdk = jdk8;
   };
 
-  projectm = libsForQt5.callPackage ../applications/audio/projectm { };
+  projectm_3 = libsForQt5.callPackage ../applications/audio/projectm_3 { };
 
   proxmark3 = libsForQt5.callPackage ../tools/security/proxmark3/default.nix {
     inherit (darwin.apple_sdk_11_0.frameworks) Foundation AppKit;
