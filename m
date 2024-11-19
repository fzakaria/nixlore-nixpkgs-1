From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/93] libretro.mednafen-pce: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:24 +0000
Message-ID: <357228.patch.a00a3734e052@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/a00a3734e052e89900be481a46d4935a64d4f9ab
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 10 +-------
 .../emulators/retroarch/cores/beetle-pce.nix  | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/beetle-pce.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index aaca31f33272..09917bbdbd0d 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -93,15 +93,7 @@ lib.makeScope newScope (self: rec {
 
   beetle-ngp = self.callPackage ./cores/beetle-ngp.nix { };
 
-  beetle-pce = mkLibretroCore {
-    core = "mednafen-pce";
-    repo = "beetle-pce";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of Mednafen's PC Engine core to libretro";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  beetle-pce = self.callPackage ./cores/beetle-pce.nix { };
 
   beetle-pce-fast = mkLibretroCore {
     core = "mednafen-pce-fast";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-pce.nix b/pkgs/applications/emulators/retroarch/cores/beetle-pce.nix
new file mode 100644
index 000000000000..934ff1e0ba0d
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-pce.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "mednafen-pce";
+  version = "unstable-2024-11-15";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "beetle-pce-libretro";
+    rev = "af28fb0385d00e0292c4703b3aa7e72762b564d2";
+    hash = "sha256-W+74RTIidSUdviihLy926OvlSdqMECvOLEEiWMtB50w=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of Mednafen's PC Engine core to libretro";
+    homepage = "https://github.com/libretro/beetle-pce-libretro";
+    license = lib.licenses.gpl2Only;
+  };
+}
