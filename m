From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/93] libretro.mame2016: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:05 +0000
Message-ID: <357228.patch.21a3d16115a6@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/21a3d16115a6947ae9e94af87f97294dcb9ba95d
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 16 +------
 .../emulators/retroarch/cores/mame2016.nix    | 43 ++++++++++---------
 2 files changed, 24 insertions(+), 35 deletions(-)

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 640aaaa44aa5..2d28737fcc2e 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -181,21 +181,7 @@ lib.makeScope newScope (self: rec {
 
   mame2015 = self.callPackage ./cores/mame2015.nix {  };
 
-  mame2016 = mkLibretroCore {
-    core = "mame2016";
-    patches = [ ./patches/mame2016-python311.patch ];
-    extraNativeBuildInputs = [ python3 ];
-    extraBuildInputs = [ alsa-lib ];
-    makeFlags = [ "PYTHON_EXECUTABLE=python3" ];
-    # Build failures when this is set to a bigger number
-    NIX_BUILD_CORES = 8;
-    # Fix build errors in GCC13
-    NIX_CFLAGS_COMPILE = "-Wno-error -fpermissive";
-    meta = {
-      description = "Port of MAME ~2016 to libretro, compatible with MAME 0.174 sets";
-      license = with lib.licenses; [ bsd3 gpl2Plus ];
-    };
-  };
+  mame2016 = self.callPackage ./cores/mame2016.nix {  };
 
   melonds = mkLibretroCore {
     core = "melonds";
diff --git a/pkgs/applications/emulators/retroarch/cores/mame2016.nix b/pkgs/applications/emulators/retroarch/cores/mame2016.nix
index fb3d61964344..a98b98a7ace0 100644
--- a/pkgs/applications/emulators/retroarch/cores/mame2016.nix
+++ b/pkgs/applications/emulators/retroarch/cores/mame2016.nix
@@ -1,33 +1,36 @@
 {
   lib,
   alsa-lib,
-  fetchfromgithub,
-  mklibretrocore,
+  fetchFromGitHub,
+  mkLibretroCore,
   python3,
 }:
-mklibretrocore {
+mkLibretroCore {
   core = "mame2016";
   version = "unstable-2024-04-06";
 
-        "src": {
-            "owner": "libretro",
-            "repo": "mame2016-libretro",
-            "rev": "01058613a0109424c4e7211e49ed83ac950d3993",
-            "hash": "sha256-IsM7f/zlzvomVOYlinJVqZllUhDfy4NNTeTPtNmdVak="
-        },
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "mame2016-libretro";
+    rev = "01058613a0109424c4e7211e49ed83ac950d3993";
+    hash = "sha256-IsM7f/zlzvomVOYlinJVqZllUhDfy4NNTeTPtNmdVak=";
+  };
 
-  patches = [ ./patches/mame2015-python311.patch ];
-  makeflags = [ "python=python3" ];
-  extranativebuildinputs = [ python3 ];
-  extrabuildinputs = [ alsa-lib ];
-  makefile = "makefile";
-  # build failures when this is set to a bigger number
-  nix_build_cores = 8;
+  patches = [ ./patches/mame2016-python311.patch ];
+  extraNativeBuildInputs = [ python3 ];
+  extraBuildInputs = [ alsa-lib ];
+  makeFlags = [ "PYTHON_EXECUTABLE=python3" ];
+  # Build failures when this is set to a bigger number
+  NIX_BUILD_CORES = 8;
+  # Fix build errors in GCC13
+  NIX_CFLAGS_COMPILE = "-Wno-error -fpermissive";
 
   meta = {
-    description = "port of mame ~2015 to libretro, compatible with mame 0.160 sets";
-    homepage = "https://github.com/libretro/mame2015-libretro";
-    # mame license, non-commercial clause
-    license = lib.licenses.unfreeredistributable;
+    description = "Port of MAME ~2016 to libretro, compatible with MAME 0.174 sets";
+    homepage = "https://github.com/libretro/mame2016-libretro";
+    license = with lib.licenses; [
+      bsd3
+      gpl2Plus
+    ];
   };
 }
