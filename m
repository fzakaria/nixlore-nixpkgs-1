From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/93] libretro.ppsspp: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:24 +0000
Message-ID: <357228.patch.215e0d401257@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/215e0d401257baf045fe9b08d6ba7bc0fc985fd8
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 21 +------
 .../emulators/retroarch/cores/ppsspp.nix      | 55 +++++++++++++++++++
 2 files changed, 56 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/ppsspp.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 41dc9c278ce3..2fc6b82c5e65 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -220,26 +220,7 @@ lib.makeScope newScope (self: rec {
 
   play = self.callPackage ./cores/play.nix {  };
 
-  ppsspp = mkLibretroCore {
-    core = "ppsspp";
-    extraNativeBuildInputs = [ cmake pkg-config python3 ];
-    extraBuildInputs = [ libGLU libGL libzip snappy xorg.libX11 ];
-    makefile = "Makefile";
-    cmakeFlags = [
-      "-DLIBRETRO=ON"
-      # USE_SYSTEM_FFMPEG=ON causes several glitches during video playback
-      # See: https://github.com/NixOS/nixpkgs/issues/304616
-      "-DUSE_SYSTEM_FFMPEG=OFF"
-      "-DUSE_SYSTEM_SNAPPY=ON"
-      "-DUSE_SYSTEM_LIBZIP=ON"
-      "-DOpenGL_GL_PREFERENCE=GLVND"
-    ];
-    postBuild = "cd lib";
-    meta = {
-      description = "ppsspp libretro port";
-      license = lib.licenses.gpl2Plus;
-    };
-  };
+  ppsspp = self.callPackage ./cores/ppsspp.nix {  };
 
   prboom = mkLibretroCore {
     core = "prboom";
diff --git a/pkgs/applications/emulators/retroarch/cores/ppsspp.nix b/pkgs/applications/emulators/retroarch/cores/ppsspp.nix
new file mode 100644
index 000000000000..78db8a8db409
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/ppsspp.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  libGL,
+  libGLU,
+  libzip,
+  mkLibretroCore,
+  pkg-config,
+  python3,
+  snappy,
+  xorg,
+}:
+mkLibretroCore {
+  core = "ppsspp";
+  version = "unstable-2024-11-15";
+
+  src = fetchFromGitHub {
+    owner = "hrydgard";
+    repo = "ppsspp";
+    rev = "2402eea4b16908ad59079bcf3fab06ba63531a3c";
+    hash = "sha256-bpeiZdcXkGWLFZOsxTGuVmo4xAiUb9v5Wf6pWkt5JV0=";
+    fetchSubmodules = true;
+  };
+
+  extraNativeBuildInputs = [
+    cmake
+    pkg-config
+    python3
+  ];
+  extraBuildInputs = [
+    libGLU
+    libGL
+    libzip
+    snappy
+    xorg.libX11
+  ];
+  makefile = "Makefile";
+  cmakeFlags = [
+    "-DLIBRETRO=ON"
+    # USE_SYSTEM_FFMPEG=ON causes several glitches during video playback
+    # See: https://github.com/NixOS/nixpkgs/issues/304616
+    "-DUSE_SYSTEM_FFMPEG=OFF"
+    "-DUSE_SYSTEM_SNAPPY=ON"
+    "-DUSE_SYSTEM_LIBZIP=ON"
+    "-DOpenGL_GL_PREFERENCE=GLVND"
+  ];
+  postBuild = "cd lib";
+
+  meta = {
+    description = "PPSSPP libretro port";
+    homepage = "https://github.com/hrydgard/ppsspp";
+    license = lib.licenses.gpl2Plus;
+  };
+}
