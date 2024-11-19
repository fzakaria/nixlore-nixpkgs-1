From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/93] libretro.freeintv: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:51 +0000
Message-ID: <357228.patch.225b5a48769b@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/225b5a48769bf6fa8d2c82f1eea07a39e844a77b
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +------
 .../emulators/retroarch/cores/freeintv.nix    | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/freeintv.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 7e597889c956..845570c7c1c5 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -153,14 +153,7 @@ lib.makeScope newScope (self: rec {
 
   fmsx = self.callPackage ./cores/fmsx.nix {  };
 
-  freeintv = mkLibretroCore {
-    core = "freeintv";
-    makefile = "Makefile";
-    meta = {
-      description = "FreeIntv libretro port";
-      license = lib.licenses.gpl3Only;
-    };
-  };
+  freeintv = self.callPackage ./cores/freeintv.nix {  };
 
   fuse = mkLibretroCore {
     core = "fuse";
diff --git a/pkgs/applications/emulators/retroarch/cores/freeintv.nix b/pkgs/applications/emulators/retroarch/cores/freeintv.nix
new file mode 100644
index 000000000000..a99be9271590
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/freeintv.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "freeintv";
+  version = "unstable-2024-06-28";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "freeintv";
+    rev = "6bd91d0d83d896e66b9fd7e5e239f93f00e4ad87";
+    hash = "sha256-P3devj/aAa0e/QpV68kQkLAvhrVGO8O8ijkUAobgUb0=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "FreeIntv libretro port";
+    homepage = "https://github.com/libretro/freeintv";
+    license = lib.licenses.gpl3Only;
+  };
+}
