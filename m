From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 81/93] libretro.swanstation: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:39 +0000
Message-ID: <357228.patch.35a15946800b@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/35a15946800b19ee36acb3b94a4f186f41f83467
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 13 +--------
 .../emulators/retroarch/cores/swanstation.nix | 29 +++++++++++++++++++
 2 files changed, 30 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/swanstation.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 87643c0d3451..51c22146d160 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -252,18 +252,7 @@ lib.makeScope newScope (self: rec {
 
   stella2014 = self.callPackage ./cores/stella2014.nix {  };
 
-  swanstation = mkLibretroCore {
-    core = "swanstation";
-    extraNativeBuildInputs = [ cmake ];
-    makefile = "Makefile";
-    cmakeFlags = [
-      "-DBUILD_LIBRETRO_CORE=ON"
-    ];
-    meta = {
-      description = "Port of SwanStation (a fork of DuckStation) to libretro";
-      license = lib.licenses.gpl3Only;
-    };
-  };
+  swanstation = self.callPackage ./cores/swanstation.nix {  };
 
   tgbdual = mkLibretroCore {
     core = "tgbdual";
diff --git a/pkgs/applications/emulators/retroarch/cores/swanstation.nix b/pkgs/applications/emulators/retroarch/cores/swanstation.nix
new file mode 100644
index 000000000000..aa87dc8178b1
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/swanstation.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "swanstation";
+  version = "unstable-2024-07-24";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "swanstation";
+    rev = "37cd87e14ca09ac1b558e5b2c7db4ad256865bbb";
+    hash = "sha256-dNIxlTPoY4S6VMtTN22ti3DE4aU/8XN/XhAo3DMNR/E=";
+  };
+
+  extraNativeBuildInputs = [ cmake ];
+  makefile = "Makefile";
+  cmakeFlags = [
+    "-DBUILD_LIBRETRO_CORE=ON"
+  ];
+
+  meta = {
+    description = "Port of SwanStation (a fork of DuckStation) to libretro";
+    homepage = "https://github.com/libretro/swanstation";
+    license = lib.licenses.gpl3Only;
+  };
+}
