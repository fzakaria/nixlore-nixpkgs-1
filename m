From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/93] libretro.mame2003-plus: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:02 +0000
Message-ID: <357228.patch.5dab5710c5c1@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/5dab5710c5c11fbab7bef13c3291cbdc86e28118
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 10 +-------
 .../retroarch/cores/mame2003-plus.nix         | 25 +++++++++++++++++++
 2 files changed, 26 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/mame2003-plus.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 27e6feed4d96..aaec6a7f9d89 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -175,15 +175,7 @@ lib.makeScope newScope (self: rec {
 
   mame2003 = self.callPackage ./cores/mame2003.nix {  };
 
-  mame2003-plus = mkLibretroCore {
-    core = "mame2003-plus";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of MAME ~2003+ to libretro, compatible with MAME 0.78 sets";
-      # MAME license, non-commercial clause
-      license = lib.licenses.unfreeRedistributable;
-    };
-  };
+  mame2003-plus = self.callPackage ./cores/mame2003-plus.nix {  };
 
   mame2010 = mkLibretroCore {
     core = "mame2010";
diff --git a/pkgs/applications/emulators/retroarch/cores/mame2003-plus.nix b/pkgs/applications/emulators/retroarch/cores/mame2003-plus.nix
new file mode 100644
index 000000000000..048211d985c3
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/mame2003-plus.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "mame2003-plus";
+  version = "unstable-2024-11-01";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "mame2003-plus-libretro";
+    rev = "b00ea1c9574126d75ae7b80c3b41e1186421fc1d";
+    hash = "sha256-Zq4P5UsZh3p9/zasfTC+pzWiLAo7T2qAgZw4bJ4ADdM=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of MAME ~2003+ to libretro, compatible with MAME 0.78 sets";
+    homepage = "https://github.com/libretro/mame2003-plus-libretro";
+    # MAME license, non-commercial clause
+    license = lib.licenses.unfreeRedistributable;
+  };
+}
