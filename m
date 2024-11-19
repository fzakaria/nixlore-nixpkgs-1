From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 84/93] libretro.tic80: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:42 +0000
Message-ID: <357228.patch.0ea40e12d79d@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/0ea40e12d79db9aed77f81de0041ad6ccb429180
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 20 +--------
 .../emulators/retroarch/cores/tic80.nix       | 41 +++++++++++++++++++
 2 files changed, 42 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/tic80.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 4d74950466b7..c20c529aba84 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -258,25 +258,7 @@ lib.makeScope newScope (self: rec {
 
   thepowdertoy = self.callPackage ./cores/thepowdertoy.nix {  };
 
-  tic80 = mkLibretroCore {
-    core = "tic80";
-    extraNativeBuildInputs = [ cmake pkg-config ];
-    makefile = "Makefile";
-    cmakeFlags = [
-      "-DBUILD_LIBRETRO=ON"
-      "-DBUILD_DEMO_CARTS=OFF"
-      "-DBUILD_PRO=OFF"
-      "-DBUILD_PLAYER=OFF"
-      "-DBUILD_SDL=OFF"
-      "-DBUILD_SOKOL=OFF"
-    ];
-    preConfigure = "cd core";
-    postBuild = "cd lib";
-    meta = {
-      description = "Port of TIC-80 to libretro";
-      license = lib.licenses.mit;
-    };
-  };
+  tic80 = self.callPackage ./cores/tic80.nix {  };
 
   twenty-fortyeight = mkLibretroCore {
     core = "2048";
diff --git a/pkgs/applications/emulators/retroarch/cores/tic80.nix b/pkgs/applications/emulators/retroarch/cores/tic80.nix
new file mode 100644
index 000000000000..2e637e9a1e74
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/tic80.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  mkLibretroCore,
+  pkg-config,
+}:
+mkLibretroCore {
+  core = "tic80";
+  version = "unstable-2024-05-13";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "tic-80";
+    rev = "6412f72d0f4725c153ce3d245729b829e713542e";
+    hash = "sha256-RFp8sTSRwD+cgW3EYk3nBeY+zVKgZVQI5mjtfe2a64Q=";
+    fetchSubmodules = true;
+  };
+
+  extraNativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  makefile = "Makefile";
+  cmakeFlags = [
+    "-DBUILD_LIBRETRO=ON"
+    "-DBUILD_DEMO_CARTS=OFF"
+    "-DBUILD_PRO=OFF"
+    "-DBUILD_PLAYER=OFF"
+    "-DBUILD_SDL=OFF"
+    "-DBUILD_SOKOL=OFF"
+  ];
+  preConfigure = "cd core";
+  postBuild = "cd lib";
+
+  meta = {
+    description = "Port of TIC-80 to libretro";
+    homepage = "https://github.com/libretro/tic-80";
+    license = lib.licenses.mit;
+  };
+}
