From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/93] libretro.play: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:23 +0000
Message-ID: <357228.patch.46ab30c61f7b@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/46ab30c61f7bf51f5b1446498684b78c4e21178f
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 16 +-----
 .../emulators/retroarch/cores/play.nix        | 53 +++++++++++++++++++
 2 files changed, 54 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/play.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index dfd2b2f76a06..41dc9c278ce3 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -218,21 +218,7 @@ lib.makeScope newScope (self: rec {
 
   picodrive = self.callPackage ./cores/picodrive.nix {  };
 
-  play = mkLibretroCore {
-    core = "play";
-    extraBuildInputs = [ boost bzip2 curl openssl icu libGL libGLU xorg.libX11 ];
-    extraNativeBuildInputs = [ cmake ];
-    makefile = "Makefile";
-    cmakeFlags = [ "-DBUILD_PLAY=OFF" "-DBUILD_LIBRETRO_CORE=ON" ];
-    postBuild = "cd Source/ui_libretro";
-    # FIXME: workaround the following GCC 13 error:
-    # error: 'printf' was not declared in this scop
-    CXXFLAGS = "-include cstdio";
-    meta = {
-      description = "Port of Play! to libretro";
-      license = lib.licenses.bsd2;
-    };
-  };
+  play = self.callPackage ./cores/play.nix {  };
 
   ppsspp = mkLibretroCore {
     core = "ppsspp";
diff --git a/pkgs/applications/emulators/retroarch/cores/play.nix b/pkgs/applications/emulators/retroarch/cores/play.nix
new file mode 100644
index 000000000000..12b3ac2d6ba6
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/play.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  boost,
+  bzip2,
+  cmake,
+  curl,
+  fetchFromGitHub,
+  icu,
+  libGL,
+  libGLU,
+  mkLibretroCore,
+  openssl,
+  xorg,
+}:
+mkLibretroCore {
+  core = "play";
+  version = "unstable-2024-10-19";
+
+  src = fetchFromGitHub {
+    owner = "jpd002";
+    repo = "Play-";
+    rev = "c3cba5418b4e5618befd9c2790498cf3cf88372a";
+    hash = "sha256-xO2Pgl1E0JFEsthTmG+Ka+NqOTWG/JeeAIa6wBWXJyc=";
+    fetchSubmodules = true;
+  };
+
+  extraBuildInputs = [
+    boost
+    bzip2
+    curl
+    openssl
+    icu
+    libGL
+    libGLU
+    xorg.libX11
+  ];
+  extraNativeBuildInputs = [ cmake ];
+  makefile = "Makefile";
+  cmakeFlags = [
+    "-DBUILD_PLAY=OFF"
+    "-DBUILD_LIBRETRO_CORE=ON"
+  ];
+  postBuild = "cd Source/ui_libretro";
+  # FIXME: workaround the following GCC 13 error:
+  # error: 'printf' was not declared in this scop
+  env.CXXFLAGS = "-include cstdio";
+
+  meta = {
+    description = "Port of Play! to libretro";
+    homepage = "https://github.com/jpd002/Play-";
+    license = lib.licenses.bsd2;
+  };
+}
