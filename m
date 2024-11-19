From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 82/93] libretro.tgbdual: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:40 +0000
Message-ID: <357228.patch.dce5b44ed781@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/dce5b44ed781122a8fcbee2620b6434bd376c53a
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +------
 .../emulators/retroarch/cores/tgbdual.nix     | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/tgbdual.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 51c22146d160..75258a75c789 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -254,14 +254,7 @@ lib.makeScope newScope (self: rec {
 
   swanstation = self.callPackage ./cores/swanstation.nix {  };
 
-  tgbdual = mkLibretroCore {
-    core = "tgbdual";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of TGBDual to libretro";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  tgbdual = self.callPackage ./cores/tgbdual.nix {  };
 
   thepowdertoy = mkLibretroCore {
     core = "thepowdertoy";
diff --git a/pkgs/applications/emulators/retroarch/cores/tgbdual.nix b/pkgs/applications/emulators/retroarch/cores/tgbdual.nix
new file mode 100644
index 000000000000..7297818539c8
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/tgbdual.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "tgbdual";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "tgbdual-libretro";
+    rev = "8d305769eebd67266c284558f9d3a30498894d3d";
+    hash = "sha256-3mlnTgp43qC3yifpr6pvtC4vslddcf6mephKA183vEk=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of TGBDual to libretro";
+    homepage = "https://github.com/libretro/tgbdual-libretro";
+    license = lib.licenses.gpl2Only;
+  };
+}
