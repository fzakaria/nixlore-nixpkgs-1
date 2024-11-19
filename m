From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/93] libretro.pcsx-rearmed: renamed from pcsx_rearmed, move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:21 +0000
Message-ID: <357228.patch.54b719f02d11@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/54b719f02d11e63acc68d2c9e3fa877f23773cb3
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 10 ++------
 .../retroarch/cores/pcsx-rearmed.nix          | 24 +++++++++++++++++++
 2 files changed, 26 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/pcsx-rearmed.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index c0b1919c4bc3..89049803bea1 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -213,14 +213,8 @@ lib.makeScope newScope (self: rec {
 
   pcsx2 = self.callPackage ./cores/pcsx2.nix {  };
 
-  pcsx-rearmed = mkLibretroCore {
-    core = "pcsx_rearmed";
-    dontConfigure = true;
-    meta = {
-      description = "Port of PCSX ReARMed with GNU lightning to libretro";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  pcsx-rearmed = self.callPackage ./cores/pcsx-rearmed.nix {  };
+  pcsx_rearmed = lib.lowPrio(self.pcsx-rearmed); # added 2024-11-20
 
   picodrive = mkLibretroCore {
     core = "picodrive";
diff --git a/pkgs/applications/emulators/retroarch/cores/pcsx-rearmed.nix b/pkgs/applications/emulators/retroarch/cores/pcsx-rearmed.nix
new file mode 100644
index 000000000000..92405ee175b9
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/pcsx-rearmed.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "pcsx-rearmed";
+  version = "unstable-2024-11-17";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "pcsx_rearmed";
+    rev = "e3d7ea45c75f2752e351d5c5b54cf7e79e66d26e";
+    hash = "sha256-dJqomyUHYQ+vpyu7/w2S/NidgYbHiGBWjebFQAXjzI0=";
+  };
+
+  dontConfigure = true;
+
+  meta = {
+    description = "Port of PCSX ReARMed to libretro";
+    homepage = "https://github.com/libretro/pcsx_rearmed";
+    license = lib.licenses.gpl2Only;
+  };
+}
