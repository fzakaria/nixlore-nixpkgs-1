From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/93] libretro.beetle-pce-fast: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:25 +0000
Message-ID: <357228.patch.36ec2ddc20af@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/36ec2ddc20afed4413616554aa15584642a4a556
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 10 +-------
 .../retroarch/cores/beetle-pce-fast.nix       | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/beetle-pce-fast.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 09917bbdbd0d..3860a11cb142 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -95,15 +95,7 @@ lib.makeScope newScope (self: rec {
 
   beetle-pce = self.callPackage ./cores/beetle-pce.nix { };
 
-  beetle-pce-fast = mkLibretroCore {
-    core = "mednafen-pce-fast";
-    repo = "beetle-pce-fast";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of Mednafen's PC Engine fast core to libretro";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  beetle-pce-fast = self.callPackage ./cores/beetle-pce-fast.nix { };
 
   beetle-pcfx = mkLibretroCore {
     core = "mednafen-pcfx";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-pce-fast.nix b/pkgs/applications/emulators/retroarch/cores/beetle-pce-fast.nix
new file mode 100644
index 000000000000..1af81b8c3c27
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-pce-fast.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "mednafen-pce-fast";
+  version = "unstable-2024-11-15";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "beetle-pce-fast-libretro";
+    rev = "931586f0512663f625a6e981d3047a6620281ab5";
+    hash = "sha256-9Nne4upiQNSAlTZsyXcLNIwN8MMKUO1ycahowYW1sWg=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of Mednafen's PC Engine fast core to libretro";
+    homepage = "https://github.com/libretro/beetle-pce-fast-libretro";
+    license = lib.licenses.gpl2Only;
+  };
+}
