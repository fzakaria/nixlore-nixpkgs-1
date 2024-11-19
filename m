From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/93] libretro.mame2003: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:01 +0000
Message-ID: <357228.patch.2aff23484753@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/2aff2348475301282b5572a8ed3ad7e6e5015faa
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 10 +-------
 .../emulators/retroarch/cores/mame2003.nix    | 25 +++++++++++++++++++
 2 files changed, 26 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/mame2003.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index ed809ceaa73d..27e6feed4d96 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -173,15 +173,7 @@ lib.makeScope newScope (self: rec {
 
   mame2000 = self.callPackage ./cores/mame2000.nix {  };
 
-  mame2003 = mkLibretroCore {
-    core = "mame2003";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of MAME ~2003 to libretro, compatible with MAME 0.78 sets";
-      # MAME license, non-commercial clause
-      license = lib.licenses.unfreeRedistributable;
-    };
-  };
+  mame2003 = self.callPackage ./cores/mame2003.nix {  };
 
   mame2003-plus = mkLibretroCore {
     core = "mame2003-plus";
diff --git a/pkgs/applications/emulators/retroarch/cores/mame2003.nix b/pkgs/applications/emulators/retroarch/cores/mame2003.nix
new file mode 100644
index 000000000000..96786a4c1a0e
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/mame2003.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "mame2003";
+  version = "unstable-2024-11-01";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "mame2003-libretro";
+    rev = "6d543115531fc96422b73c989a628600cacbea50";
+    hash = "sha256-jFzFQVB0uiSRa82sq1fiMEXyzzDJqRANNgq5hj/ZAl4=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of MAME ~2003 to libretro, compatible with MAME 0.78 sets";
+    homepage = "https://github.com/libretro/mame2003-libretro";
+    # MAME license, non-commercial clause
+    license = lib.licenses.unfreeRedistributable;
+  };
+}
