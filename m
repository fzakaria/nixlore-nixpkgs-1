From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/93] libretro.beetle-vb: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:31 +0000
Message-ID: <357228.patch.8a29897d5f88@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/8a29897d5f88279461eaf45f9ae38451c9a6d3c1
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 10 +-------
 .../emulators/retroarch/cores/beetle-vb.nix   | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/beetle-vb.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index df4098717e9f..a6e4edd22ddd 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -109,15 +109,7 @@ lib.makeScope newScope (self: rec {
 
   beetle-supergrafx = self.callPackage ./cores/beetle-supergrafx.nix { };
 
-  beetle-vb = mkLibretroCore {
-    core = "mednafen-vb";
-    repo = "beetle-vb";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of Mednafen's VirtualBoy core to libretro";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  beetle-vb = self.callPackage ./cores/beetle-vb.nix { };
 
   beetle-wswan = mkLibretroCore {
     core = "mednafen-wswan";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-vb.nix b/pkgs/applications/emulators/retroarch/cores/beetle-vb.nix
new file mode 100644
index 000000000000..1262b40854c7
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-vb.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "mednafen-vb";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "beetle-vb-libretro";
+    rev = "8f837ebc077afdd6652efb2827fd8308a07113ca";
+    hash = "sha256-eAnBubNhj78G4r8OHVqwFXGOSA9wEYI6ZwNyiwDW8W8=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of Mednafen's VirtualBoy core to libretro";
+    homepage = "https://github.com/libretro/beetle-vb-libretro";
+    license = lib.licenses.gpl2Only;
+  };
+}
