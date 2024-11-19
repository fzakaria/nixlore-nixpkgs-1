From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/93] libretro.bluemsx: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:34 +0000
Message-ID: <357228.patch.ee8af6d04a6f@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/ee8af6d04a6f635424f88da317c025444e23bb97
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  8 +------
 .../emulators/retroarch/cores/bluemsx.nix     | 22 +++++++++++++++++++
 2 files changed, 23 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/bluemsx.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index ed2066a7ba62..948c0b35fff8 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -115,13 +115,7 @@ lib.makeScope newScope (self: rec {
 
   blastem = self.callPackage ./cores/blastem.nix { };
 
-  bluemsx = mkLibretroCore {
-    core = "bluemsx";
-    meta = {
-      description = "Port of BlueMSX to libretro";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  bluemsx = self.callPackage ./cores/bluemsx.nix { };
 
   bsnes = mkLibretroCore {
     core = "bsnes";
diff --git a/pkgs/applications/emulators/retroarch/cores/bluemsx.nix b/pkgs/applications/emulators/retroarch/cores/bluemsx.nix
new file mode 100644
index 000000000000..f3be7a2d1ca5
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/bluemsx.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "bluemsx";
+  version = "unstable-2024-10-22";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "bluemsx-libretro";
+    rev = "01ce142ccb85c302420cb962d1b6e6a68a6ce076";
+    hash = "sha256-h3Zpv+h6CbM1pdSOXsjN0pFUjXLn5T/R5W55VZXpMVM=";
+  };
+
+  meta = {
+    description = "Port of BlueMSX to libretro";
+    homepage = "https://github.com/libretro/blueMSX-libretro";
+    license = lib.licenses.gpl2Only;
+  };
+}
