From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 78/93] libretro.snes9x2010: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:36 +0000
Message-ID: <357228.patch.5819c9c742a8@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/5819c9c742a81aebedbbd8c16f5e27e47f2873fa
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +------
 .../emulators/retroarch/cores/snes9x2010.nix  | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/snes9x2010.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 94e992b46776..e88262b29a25 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -246,14 +246,7 @@ lib.makeScope newScope (self: rec {
 
   snes9x2005-plus = self.snes9x2005.override { withBlarggAPU = true; };
 
-  snes9x2010 = mkLibretroCore {
-    core = "snes9x2010";
-    meta = {
-      description = "Optimized port/rewrite of SNES9x 1.52+ to Libretro";
-      # Non-commercial clause
-      license = lib.licenses.unfreeRedistributable;
-    };
-  };
+  snes9x2010 = self.callPackage ./cores/snes9x2010.nix {  };
 
   stella = mkLibretroCore {
     core = "stella";
diff --git a/pkgs/applications/emulators/retroarch/cores/snes9x2010.nix b/pkgs/applications/emulators/retroarch/cores/snes9x2010.nix
new file mode 100644
index 000000000000..8b913e7fa4a4
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/snes9x2010.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore rec {
+  core = "snes9x2010";
+  version = "unstable-2024-11-18";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "snes9x2010";
+    rev = "f9ae8fd28b13070a945a829ccf41cbf90a21d0f7";
+    hash = "sha256-nsExAYnzDenPvXzeN60jGykRTrCGMi/mRPV+vgS8ZtE=";
+  };
+
+  makeFlags = [ "GIT_VERSION=${builtins.substring 0 7 src.rev}" ];
+
+  meta = {
+    description = "Optimized port/rewrite of SNES9x 1.52+ to Libretro";
+    homepage = "https://github.com/libretro/snes9x2010";
+    license = lib.licenses.unfreeRedistributable;
+  };
+}
