From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/93] libretro.fuse: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:52 +0000
Message-ID: <357228.patch.893a1384e45d@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/893a1384e45d0d57ef1e2e353b0d47ec9b7adca5
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  8 +------
 .../emulators/retroarch/cores/fuse.nix        | 22 +++++++++++++++++++
 2 files changed, 23 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/fuse.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 845570c7c1c5..e73fc71d05c8 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -155,13 +155,7 @@ lib.makeScope newScope (self: rec {
 
   freeintv = self.callPackage ./cores/freeintv.nix {  };
 
-  fuse = mkLibretroCore {
-    core = "fuse";
-    meta = {
-      description = "Port of the Fuse Unix Spectrum Emulator to libretro";
-      license = lib.licenses.gpl3Only;
-    };
-  };
+  fuse = self.callPackage ./cores/fuse.nix {  };
 
   gambatte = mkLibretroCore {
     core = "gambatte";
diff --git a/pkgs/applications/emulators/retroarch/cores/fuse.nix b/pkgs/applications/emulators/retroarch/cores/fuse.nix
new file mode 100644
index 000000000000..1bfd08e81fb0
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/fuse.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "fuse";
+  version = "unstable-2024-09-20";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "fuse-libretro";
+    rev = "6fd07d90acc38a1b8835bf16539b833f21aaa38f";
+    hash = "sha256-q5vcFNr1RBeTaw1R2LDY9xLU1oGeWtPemTdliWR+39s=";
+  };
+
+  meta = {
+    description = "Port of the Fuse Unix Spectrum Emulator to libretro";
+    homepage = "https://github.com/libretro/fuse-libretro";
+    license = lib.licenses.gpl3Only;
+  };
+}
