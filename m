From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/93] libretro.desmume: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:39 +0000
Message-ID: <357228.patch.2c54c27cbe77@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/2c54c27cbe77ef454b7d26c85f25a8d0cf3cc517
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 12 +-----
 .../emulators/retroarch/cores/desmume.nix     | 40 +++++++++++++++++++
 2 files changed, 41 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/desmume.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 3ea8b478a469..3a1603af73a4 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -129,17 +129,7 @@ lib.makeScope newScope (self: rec {
 
   citra = self.callPackage ./cores/citra.nix {  };
 
-  desmume = mkLibretroCore {
-    core = "desmume";
-    preBuild = "cd desmume/src/frontend/libretro";
-    extraBuildInputs = [ libpcap libGLU libGL xorg.libX11 ];
-    makeFlags = lib.optional stdenv.hostPlatform.isAarch32 "platform=armv-unix"
-      ++ lib.optional (!stdenv.hostPlatform.isx86) "DESMUME_JIT=0";
-    meta = {
-      description = "Port of DeSmuME to libretro";
-      license = lib.licenses.gpl2Plus;
-    };
-  };
+  desmume = self.callPackage ./cores/desmume.nix {  };
 
   desmume2015 = mkLibretroCore {
     core = "desmume2015";
diff --git a/pkgs/applications/emulators/retroarch/cores/desmume.nix b/pkgs/applications/emulators/retroarch/cores/desmume.nix
new file mode 100644
index 000000000000..5236a4bddc1f
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/desmume.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  mkLibretroCore,
+  libpcap,
+  libGLU,
+  libGL,
+  xorg,
+}:
+mkLibretroCore {
+  core = "desmume";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "desmume";
+    rev = "7f05a8d447b00acd9e0798aee97b4f72eb505ef9";
+    hash = "sha256-BttWMunVbfPOTGx+DV+3QyOwW+55tgXKVIn99DZhbBI=";
+  };
+
+  extraBuildInputs = [
+    libpcap
+    libGLU
+    libGL
+    xorg.libX11
+  ];
+
+  makeFlags =
+    lib.optional stdenv.hostPlatform.isAarch32 "platform=armv-unix"
+    ++ lib.optional (!stdenv.hostPlatform.isx86) "DESMUME_JIT=0";
+
+  preBuild = "cd desmume/src/frontend/libretro";
+
+  meta = {
+    description = "Port of DeSmuME to libretro";
+    homepage = "https://github.com/libretro/desmume";
+    license = lib.licenses.gpl2Plus;
+  };
+}
