From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/93] libretro.mupen64plus: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:12 +0000
Message-ID: <357228.patch.87c06feb0129@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/87c06feb0129fdc0efb76447e11bb7d8f3a68f44
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 18 +-------
 .../emulators/retroarch/cores/mupen64plus.nix | 44 +++++++++++++++++++
 2 files changed, 45 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/mupen64plus.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 8151a3df5b63..9968263b3b57 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -195,23 +195,7 @@ lib.makeScope newScope (self: rec {
 
   mrboom = self.callPackage ./cores/mrboom.nix {  };
 
-  mupen64plus = mkLibretroCore {
-    core = "mupen64plus-next";
-    repo = "mupen64plus";
-    extraBuildInputs = [ libGLU libGL libpng nasm xorg.libX11 ];
-    makefile = "Makefile";
-    makeFlags = [
-      "HAVE_PARALLEL_RDP=1"
-      "HAVE_PARALLEL_RSP=1"
-      "HAVE_THR_AL=1"
-      "LLE=1"
-      "WITH_DYNAREC=${stdenv.hostPlatform.parsed.cpu.name}"
-    ];
-    meta = {
-      description = "Libretro port of Mupen64 Plus, GL only";
-      license = lib.licenses.gpl3Only;
-    };
-  };
+  mupen64plus = self.callPackage ./cores/mupen64plus.nix {  };
 
   neocd = mkLibretroCore {
     core = "neocd";
diff --git a/pkgs/applications/emulators/retroarch/cores/mupen64plus.nix b/pkgs/applications/emulators/retroarch/cores/mupen64plus.nix
new file mode 100644
index 000000000000..41aff713cba6
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/mupen64plus.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libGL,
+  libGLU,
+  libpng,
+  mkLibretroCore,
+  nasm,
+  xorg,
+}:
+mkLibretroCore {
+  core = "mupen64plus-next";
+  version = "unstable-2024-10-29";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "mupen64plus-libretro-nx";
+    rev = "4249e39b2c200e5f0895385f76d99928785f2bea";
+    hash = "sha256-nII/PMYo2xLznmAcKs6jDWGRS1DC3tiDeT6KJKRnaCI=";
+  };
+
+  extraBuildInputs = [
+    libGLU
+    libGL
+    libpng
+    nasm
+    xorg.libX11
+  ];
+  makefile = "Makefile";
+  makeFlags = [
+    "HAVE_PARALLEL_RDP=1"
+    "HAVE_PARALLEL_RSP=1"
+    "HAVE_THR_AL=1"
+    "LLE=1"
+    "WITH_DYNAREC=${stdenv.hostPlatform.parsed.cpu.name}"
+  ];
+
+  meta = {
+    description = "Libretro port of Mupen64 Plus";
+    homepage = "https://github.com/libretro/mupen64plus-libretro-nx";
+    license = lib.licenses.gpl3Only;
+  };
+}
