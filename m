From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/93] libretro.beetle-gba: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:21 +0000
Message-ID: <357228.patch.36b0d8f9ece3@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/36b0d8f9ece3d47bb5797bf52c7afc904c6dbb88
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 10 +------
 .../emulators/retroarch/cores/beetle-gba.nix  | 28 +++++++++++++++++++
 .../emulators/retroarch/mkLibretroCore.nix    |  6 ++--
 3 files changed, 32 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/beetle-gba.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index fc9922ca23d3..046fccc0eeac 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -87,15 +87,7 @@ lib.makeScope newScope (self: rec {
 
   atari800 = self.callPackage ./cores/atari800.nix { };
 
-  beetle-gba = mkLibretroCore {
-    core = "mednafen-gba";
-    repo = "beetle-gba";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of Mednafen's GameBoy Advance core to libretro";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  beetle-gba = self.callPackage ./cores/beetle-gba.nix { };
 
   beetle-lynx = mkLibretroCore {
     core = "mednafen-lynx";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-gba.nix b/pkgs/applications/emulators/retroarch/cores/beetle-gba.nix
new file mode 100644
index 000000000000..22ce05982d23
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-gba.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "mednafen-gba";
+  version = "0-unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "beetle-gba-libretro";
+    rev = "6cee80685f735ea6c2373db2622a1f1ee9f39d39";
+    hash = "sha256-a3XgExXVCUFw3GLCUkEl6now2L8qVdNOaXvrDMcT1ZE=";
+  };
+
+  makefile = "Makefile";
+
+  # TODO: move this to mkLibretroCore
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Port of Mednafen's GameBoy Advance core to libretro";
+    homepage = "https://github.com/libretro/beetle-gba-libretro";
+    license = lib.licenses.gpl2Only;
+  };
+}
diff --git a/pkgs/applications/emulators/retroarch/mkLibretroCore.nix b/pkgs/applications/emulators/retroarch/mkLibretroCore.nix
index 1d4a6ade42d3..86f05d6895e3 100644
--- a/pkgs/applications/emulators/retroarch/mkLibretroCore.nix
+++ b/pkgs/applications/emulators/retroarch/mkLibretroCore.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
 , core
-, repo
+, repo ? null # TODO: remove
 , makeWrapper
 , retroarchBare
 , zlib
@@ -73,8 +73,8 @@ stdenv.mkDerivation ({
 
   passthru = {
     inherit core libretroCore;
-    updateScript = [ ./update_cores.py repo ];
-  };
+    updateScript = lib.mkIf (repo != null) [ ./update_cores.py repo ];
+  } // (args.passthru or { });
 
   meta = with lib; {
     inherit mainProgram;
