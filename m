From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/93] libretro.beetle-supafaust: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:29 +0000
Message-ID: <357228.patch.ba415c8b021f@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/ba415c8b021fb97c93a6ba74de6ac6d05b49929c
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 10 +-------
 .../retroarch/cores/beetle-supafaust.nix      | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/beetle-supafaust.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index cd49e0d1a88c..d4c83678d224 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -105,15 +105,7 @@ lib.makeScope newScope (self: rec {
 
   beetle-saturn = self.callPackage ./cores/beetle-saturn.nix { };
 
-  beetle-supafaust = mkLibretroCore {
-    core = "mednafen-supafaust";
-    repo = "beetle-supafaust";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of Mednafen's experimental snes_faust core to libretro";
-      license = lib.licenses.gpl2Plus;
-    };
-  };
+  beetle-supafaust = self.callPackage ./cores/beetle-supafaust.nix { };
 
   beetle-supergrafx = mkLibretroCore {
     core = "mednafen-supergrafx";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-supafaust.nix b/pkgs/applications/emulators/retroarch/cores/beetle-supafaust.nix
new file mode 100644
index 000000000000..6f3f9537a00f
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-supafaust.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "mednafen-supafaust";
+  version = "unstable-2024-10-01";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "supafaust";
+    rev = "e25f66765938d33f9ad5850e8d6cd597e55b7299";
+    hash = "sha256-ZgOXHhEHt54J2B1q6uA8v6uOK53g7idJlgoC4guTGow=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of Mednafen's experimental snes_faust core to libretro";
+    homepage = "https://github.com/libretro/supafaust";
+    license = lib.licenses.gpl2Only;
+  };
+}
