From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/93] libretro.quicknes: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:28 +0000
Message-ID: <357228.patch.bdd38425123d@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/bdd38425123d157d9cfe5d926506d195bc53d2c3
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             |  9 +------
 .../emulators/retroarch/cores/quicknes.nix    | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/quicknes.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 2b24e7963b58..8229512e8a56 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -228,14 +228,7 @@ lib.makeScope newScope (self: rec {
 
   puae = self.callPackage ./cores/puae.nix {  };
 
-  quicknes = mkLibretroCore {
-    core = "quicknes";
-    makefile = "Makefile";
-    meta = {
-      description = "QuickNES libretro port";
-      license = lib.licenses.lgpl21Plus;
-    };
-  };
+  quicknes = self.callPackage ./cores/quicknes.nix {  };
 
   sameboy = mkLibretroCore {
     core = "sameboy";
diff --git a/pkgs/applications/emulators/retroarch/cores/quicknes.nix b/pkgs/applications/emulators/retroarch/cores/quicknes.nix
new file mode 100644
index 000000000000..18edd078af28
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/quicknes.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "quicknes";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "QuickNES_Core";
+    rev = "dbf19f73e3eb9701d1c7f5898f57c097e05c9fbd";
+    hash = "sha256-oFQUMp1imc8JCsQYCy1BtIUmTC+u0VcoYHpWzUpKNb4=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "QuickNES libretro port";
+    homepage = "https://github.com/libretro/QuickNES_Core";
+    license = lib.licenses.lgpl21Plus;
+  };
+}
