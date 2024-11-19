From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/93] libretro.picodrive: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:22 +0000
Message-ID: <357228.patch.6defc5ebb787@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/6defc5ebb7876b50fa65759e14998b8badabd89e
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 10 +-------
 .../emulators/retroarch/cores/picodrive.nix   | 25 +++++++++++++++++++
 2 files changed, 26 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/picodrive.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 89049803bea1..dfd2b2f76a06 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -216,15 +216,7 @@ lib.makeScope newScope (self: rec {
   pcsx-rearmed = self.callPackage ./cores/pcsx-rearmed.nix {  };
   pcsx_rearmed = lib.lowPrio(self.pcsx-rearmed); # added 2024-11-20
 
-  picodrive = mkLibretroCore {
-    core = "picodrive";
-    dontConfigure = true;
-    meta = {
-      description = "Fast MegaDrive/MegaCD/32X emulator";
-      # Non-commercial clause
-      license = lib.licenses.unfreeRedistributable;
-    };
-  };
+  picodrive = self.callPackage ./cores/picodrive.nix {  };
 
   play = mkLibretroCore {
     core = "play";
diff --git a/pkgs/applications/emulators/retroarch/cores/picodrive.nix b/pkgs/applications/emulators/retroarch/cores/picodrive.nix
new file mode 100644
index 000000000000..6c5b6e093fe0
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/picodrive.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "picodrive";
+  version = "unstable-2024-10-19";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "picodrive";
+    rev = "0daf92b57fba1fdbc124651573e88373eef28aa5";
+    hash = "sha256-rvgcGNpHhjHpg5q6qiu08lBn+Zjx87E5/Q98gPoffhE=";
+    fetchSubmodules = true;
+  };
+
+  dontConfigure = true;
+
+  meta = {
+    description = "Fast MegaDrive/MegaCD/32X emulator";
+    homepage = "https://github.com/libretro/picodrive";
+    license = lib.licenses.unfreeRedistributable;
+  };
+}
