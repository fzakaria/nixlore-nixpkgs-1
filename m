From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/93] libretro.beetle-supergrafx: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:30 +0000
Message-ID: <357228.patch.72140b806d9d@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/72140b806d9d211572679fc1a1707ed17fdff437
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 10 +-------
 .../retroarch/cores/beetle-supergrafx.nix     | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/beetle-supergrafx.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index d4c83678d224..df4098717e9f 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -107,15 +107,7 @@ lib.makeScope newScope (self: rec {
 
   beetle-supafaust = self.callPackage ./cores/beetle-supafaust.nix { };
 
-  beetle-supergrafx = mkLibretroCore {
-    core = "mednafen-supergrafx";
-    repo = "beetle-supergrafx";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of Mednafen's SuperGrafx core to libretro";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  beetle-supergrafx = self.callPackage ./cores/beetle-supergrafx.nix { };
 
   beetle-vb = mkLibretroCore {
     core = "mednafen-vb";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-supergrafx.nix b/pkgs/applications/emulators/retroarch/cores/beetle-supergrafx.nix
new file mode 100644
index 000000000000..8737d5a824b2
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-supergrafx.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "mednafen-supergrafx";
+  version = "unstable-2024-11-15";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "beetle-supergrafx-libretro";
+    rev = "a776133c34ae8da5daf7d9ccb43e3e292e2b07b0";
+    hash = "sha256-FemWW4EPQCwhrS7YEytf6fEeimdTTfzaDdyRNDIBQyk=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of Mednafen's SuperGrafx core to libretro";
+    homepage = "https://github.com/libretro/beetle-supergrafx-libretro";
+    license = lib.licenses.gpl2Only;
+  };
+}
