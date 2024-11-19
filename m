From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/93] libretro.bsnes: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:35 +0000
Message-ID: <357228.patch.5d6b38132087@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/5d6b381320874afbafed4f2cae30d8841f5c6a2c
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +------
 .../emulators/retroarch/cores/bsnes.nix       | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/bsnes.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 948c0b35fff8..6e94d6cb04e0 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -117,14 +117,7 @@ lib.makeScope newScope (self: rec {
 
   bluemsx = self.callPackage ./cores/bluemsx.nix { };
 
-  bsnes = mkLibretroCore {
-    core = "bsnes";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of bsnes to libretro";
-      license = lib.licenses.gpl3Only;
-    };
-  };
+  bsnes = self.callPackage ./cores/bsnes.nix { };
 
   bsnes-hd = mkLibretroCore {
     core = "bsnes-hd-beta";
diff --git a/pkgs/applications/emulators/retroarch/cores/bsnes.nix b/pkgs/applications/emulators/retroarch/cores/bsnes.nix
new file mode 100644
index 000000000000..533aaa0763f9
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/bsnes.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "bsnes";
+  version = "unstable-2024-09-06";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "bsnes-libretro";
+    rev = "20c55eb6333a11395ba637df8583066483e58cb2";
+    hash = "sha256-IP00xtxS3wwnQSmYltrX8GEHZX/65xnx2EsmQlE1VZM=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of bsnes to libretro";
+    homepage = "https://github.com/libretro/bsnes-libretro";
+    license = lib.licenses.gpl3Only;
+  };
+}
