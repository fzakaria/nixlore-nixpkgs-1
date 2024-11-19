From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/93] libretro.gpsp: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:55 +0000
Message-ID: <357228.patch.d5623dc94a8f@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/d5623dc94a8ffea79568c8ee0f86b0ec9723e7f5
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +------
 .../emulators/retroarch/cores/gpsp.nix        | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/gpsp.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index ebcae71a522f..5fa0d079d5fe 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -161,14 +161,7 @@ lib.makeScope newScope (self: rec {
 
   genesis-plus-gx = self.callPackage ./cores/genesis-plus-gx.nix {  };
 
-  gpsp = mkLibretroCore {
-    core = "gpsp";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of gpSP to libretro";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  gpsp = self.callPackage ./cores/gpsp.nix {  };
 
   gw = mkLibretroCore {
     core = "gw";
diff --git a/pkgs/applications/emulators/retroarch/cores/gpsp.nix b/pkgs/applications/emulators/retroarch/cores/gpsp.nix
new file mode 100644
index 000000000000..e51e86e31be9
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/gpsp.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "gpsp";
+  version = "unstable-2024-09-18";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "gpsp";
+    rev = "36061caf8cc5e15c3c92fb772b6b8560c7c59ec7";
+    hash = "sha256-o36OUdgm7p+rAMN6R2e2Lqi4oBLTyxziw7Lr20ERBg0=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of gpSP to libretro";
+    homepage = "https://github.com/libretro/gpsp";
+    license = lib.licenses.gpl2Only;
+  };
+}
