From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libretro.mame2016: fix build on GCC14
Date: Sat, 28 Dec 2024 20:16:29 +0000
Message-ID: <368916.patch.4753a565ad17@nixpkgs.nixlore.dev>
In-Reply-To: <368916@nixpkgs.nixlore.dev>
References: <368916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368916/commits/4753a565ad17b3b19e22f20e7d8e6994d7848400
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/libretro/cores/mame2016.nix       | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/mame2016.nix b/pkgs/applications/emulators/libretro/cores/mame2016.nix
index 31e929b7089a..d875058f7529 100644
--- a/pkgs/applications/emulators/libretro/cores/mame2016.nix
+++ b/pkgs/applications/emulators/libretro/cores/mame2016.nix
@@ -2,6 +2,7 @@
   lib,
   alsa-lib,
   fetchFromGitHub,
+  fetchpatch2,
   mkLibretroCore,
   python3,
 }:
@@ -16,14 +17,24 @@ mkLibretroCore {
     hash = "sha256-IsM7f/zlzvomVOYlinJVqZllUhDfy4NNTeTPtNmdVak=";
   };
 
-  patches = [ ./patches/mame2016-python311.patch ];
+  patches = [
+    ./patches/mame2016-python311.patch
+    (fetchpatch2 {
+      # fix build on GCC 14
+      url = "https://github.com/Tencent/rapidjson/commit/9bd618f545ab647e2c3bcbf2f1d87423d6edf800.patch?full_index=1";
+      hash = "sha256-NIhoEaNwlo208g9pLZOSJnW6V5wFEhPN3JskQTsrjTI=";
+      stripLen = "1";
+      extraPrefix = "3rdparty/rapidjson/";
+    })
+  ];
+
   extraNativeBuildInputs = [ python3 ];
   extraBuildInputs = [ alsa-lib ];
   makeFlags = [ "PYTHON_EXECUTABLE=python3" ];
   # Build failures when this is set to a bigger number
   NIX_BUILD_CORES = 8;
-  # Fix build errors in GCC13
-  NIX_CFLAGS_COMPILE = "-Wno-error -fpermissive";
+  # Fix build errors in GCC13, GCC14
+  NIX_CFLAGS_COMPILE = "-Wno-error -Wno-error=implicit-function-declaration -fpermissive";
 
   meta = {
     description = "Port of MAME ~2016 to libretro, compatible with MAME 0.174 sets";
