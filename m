From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/93] libretro.gambatte: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:53 +0000
Message-ID: <357228.patch.7d2f1f1ce1f4@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/7d2f1f1ce1f42cd2ddc0728854d6887cb9b5176c
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  8 +------
 .../emulators/retroarch/cores/gambatte.nix    | 22 +++++++++++++++++++
 2 files changed, 23 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/gambatte.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index e73fc71d05c8..11ac6c5573d1 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -157,13 +157,7 @@ lib.makeScope newScope (self: rec {
 
   fuse = self.callPackage ./cores/fuse.nix {  };
 
-  gambatte = mkLibretroCore {
-    core = "gambatte";
-    meta = {
-      description = "Gambatte libretro port";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  gambatte = self.callPackage ./cores/gambatte.nix {  };
 
   genesis-plus-gx = mkLibretroCore {
     core = "genesis-plus-gx";
diff --git a/pkgs/applications/emulators/retroarch/cores/gambatte.nix b/pkgs/applications/emulators/retroarch/cores/gambatte.nix
new file mode 100644
index 000000000000..d256b0d5ffaa
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/gambatte.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "gambatte";
+  version = "unstable-2024-10-04";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "gambatte-libretro";
+    rev = "3eeb65e9bcf4b2a7ca24c5cebdfa7e342177ef0f";
+    hash = "sha256-tNGMR6GIyXen9+Ktg3IvYTcPidc+5Z8TpBQu1YgmqlY=";
+  };
+
+  meta = {
+    description = "Gambatte libretro port";
+    homepage = "https://github.com/libretro/gambatte-libretro";
+    license = lib.licenses.gpl2Only;
+  };
+}
