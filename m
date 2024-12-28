From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libretro.mame2003: 0-unstable-2024-11-01 -> 0-unstable-2024-12-10
Date: Sat, 28 Dec 2024 23:45:12 +0000
Message-ID: <368955.patch.da7851fd2244@nixpkgs.nixlore.dev>
In-Reply-To: <368955@nixpkgs.nixlore.dev>
References: <368955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368955/commits/da7851fd2244096124b08b885e3018961b96169e
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/mame2003.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/mame2003.nix b/pkgs/applications/emulators/libretro/cores/mame2003.nix
index 47b83ea80c5c..7dcbb8ab29d3 100644
--- a/pkgs/applications/emulators/libretro/cores/mame2003.nix
+++ b/pkgs/applications/emulators/libretro/cores/mame2003.nix
@@ -5,15 +5,18 @@
 }:
 mkLibretroCore {
   core = "mame2003";
-  version = "0-unstable-2024-11-01";
+  version = "0-unstable-2024-12-10";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame2003-libretro";
-    rev = "6d543115531fc96422b73c989a628600cacbea50";
-    hash = "sha256-jFzFQVB0uiSRa82sq1fiMEXyzzDJqRANNgq5hj/ZAl4=";
+    rev = "b6c6d52d8d630d1a172b6b771443dcbbdb45b76d";
+    hash = "sha256-E0kymRxy5aubvcwE5sHcS4T3OEY924TAOXtJN69wp+8=";
   };
 
+  # Fix build with GCC 14
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   makefile = "Makefile";
 
   meta = {
