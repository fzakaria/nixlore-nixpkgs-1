From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/93] libretro.prboom: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:25 +0000
Message-ID: <357228.patch.aa75a15f56b2@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/aa75a15f56b2f732b8b59f94d357e1e69d710fed
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +------
 .../emulators/retroarch/cores/prboom.nix      | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/prboom.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 2fc6b82c5e65..95ec8eed6a79 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -222,14 +222,7 @@ lib.makeScope newScope (self: rec {
 
   ppsspp = self.callPackage ./cores/ppsspp.nix {  };
 
-  prboom = mkLibretroCore {
-    core = "prboom";
-    makefile = "Makefile";
-    meta = {
-      description = "Prboom libretro port";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  prboom = self.callPackage ./cores/prboom.nix {  };
 
   prosystem = mkLibretroCore {
     core = "prosystem";
diff --git a/pkgs/applications/emulators/retroarch/cores/prboom.nix b/pkgs/applications/emulators/retroarch/cores/prboom.nix
new file mode 100644
index 000000000000..b92d3159d729
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/prboom.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "prboom";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "libretro-prboom";
+    rev = "d25ccfb9739069824d8fff99e3ae78a58a09df01";
+    hash = "sha256-IaMreS2MSkFdZ3Jff2FOZBvKIIa4KIkp41LIg3PLl44=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Prboom libretro port";
+    homepage = "https://github.com/libretro/libretro-prboom";
+    license = lib.licenses.gpl2Only;
+  };
+}
