From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/93] libretro.beetle-lynx: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:22 +0000
Message-ID: <357228.patch.9ead44754bdc@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/9ead44754bdc42a5fb36fd80f3c4d9d661efbe98
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 10 +-------
 .../emulators/retroarch/cores/beetle-lynx.nix | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/beetle-lynx.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 046fccc0eeac..a5d5382c0de0 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -89,15 +89,7 @@ lib.makeScope newScope (self: rec {
 
   beetle-gba = self.callPackage ./cores/beetle-gba.nix { };
 
-  beetle-lynx = mkLibretroCore {
-    core = "mednafen-lynx";
-    repo = "beetle-lynx";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of Mednafen's Lynx core to libretro";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  beetle-lynx = self.callPackage ./cores/beetle-lynx.nix { };
 
   beetle-ngp = mkLibretroCore {
     core = "mednafen-ngp";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-lynx.nix b/pkgs/applications/emulators/retroarch/cores/beetle-lynx.nix
new file mode 100644
index 000000000000..502d8c5df34f
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-lynx.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "mednafen-lynx";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "beetle-lynx-libretro";
+    rev = "7fead71b49e0f08be5c4d4224fea73c6174763bf";
+    hash = "sha256-fYBx/bjbhRXoVIGnEg4/oMVm705ivL1os+FfVQLRSyI=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of Mednafen's Lynx core to libretro";
+    homepage = "https://github.com/libretro/beetle-lynx-libretro";
+    license = lib.licenses.gpl2Only;
+  };
+}
