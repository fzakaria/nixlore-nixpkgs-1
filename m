From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/93] libretro.beetle-ngp: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:23 +0000
Message-ID: <357228.patch.1066bbd6a401@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/1066bbd6a401e5e07b0f4a7bb183d9f2930de03e
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 10 +-------
 .../emulators/retroarch/cores/beetle-ngp.nix  | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/beetle-ngp.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index a5d5382c0de0..aaca31f33272 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -91,15 +91,7 @@ lib.makeScope newScope (self: rec {
 
   beetle-lynx = self.callPackage ./cores/beetle-lynx.nix { };
 
-  beetle-ngp = mkLibretroCore {
-    core = "mednafen-ngp";
-    repo = "beetle-ngp";
-    makefile = "Makefile";
-    meta = {
-      description = "Port of Mednafen's NeoGeo Pocket core to libretro";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  beetle-ngp = self.callPackage ./cores/beetle-ngp.nix { };
 
   beetle-pce = mkLibretroCore {
     core = "mednafen-pce";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-ngp.nix b/pkgs/applications/emulators/retroarch/cores/beetle-ngp.nix
new file mode 100644
index 000000000000..6c86135282ad
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-ngp.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "mednafen-ngp";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "beetle-ngp-libretro";
+    rev = "139fe34c8dfc5585d6ee1793a7902bca79d544de";
+    hash = "sha256-ruWnCgMxfpPHTWQ7vgNUczmGRzNKKhoZTNlUcNgm4T8=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of Mednafen's NeoGeo Pocket core to libretro";
+    homepage = "https://github.com/libretro/beetle-ngp-libretro";
+    license = lib.licenses.gpl2Only;
+  };
+}
