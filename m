From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/93] libretro.mame: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:59 +0000
Message-ID: <357228.patch.fcd77c39f033@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/fcd77c39f03355d8c0096109575762b637bffeba
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 12 +-----
 .../emulators/retroarch/cores/mame.nix        | 39 +++++++++++++++++++
 2 files changed, 40 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/mame.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index ce13f44c9efd..5d6479aef692 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -169,17 +169,7 @@ lib.makeScope newScope (self: rec {
 
   hatari = self.callPackage ./cores/hatari.nix {  };
 
-  mame = mkLibretroCore {
-    core = "mame";
-    extraNativeBuildInputs = [ python3 ];
-    extraBuildInputs = [ alsa-lib libGLU libGL ];
-    # Setting this is breaking compilation of src/3rdparty/genie for some reason
-    makeFlags = [ "ARCH=" ];
-    meta = {
-      description = "Port of MAME to libretro";
-      license = with lib.licenses; [ bsd3 gpl2Plus ];
-    };
-  };
+  mame = self.callPackage ./cores/mame.nix {  };
 
   mame2000 = mkLibretroCore {
     core = "mame2000";
diff --git a/pkgs/applications/emulators/retroarch/cores/mame.nix b/pkgs/applications/emulators/retroarch/cores/mame.nix
new file mode 100644
index 000000000000..20a8f8dd5cee
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/mame.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+  python3,
+  alsa-lib,
+  libGLU,
+  libGL,
+}:
+mkLibretroCore {
+  core = "mame";
+  version = "unstable-2024-11-01";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "mame";
+    rev = "a67797ad2f7516906ed7acef87569c6f35ca8739";
+    hash = "sha256-MF6MWQftHBYL1Uv3ZYKFqCH24nd1+M73rhUzkdftMzk=";
+    fetchSubmodules = true;
+  };
+
+  extraNativeBuildInputs = [ python3 ];
+  extraBuildInputs = [
+    alsa-lib
+    libGLU
+    libGL
+  ];
+  # Setting this is breaking compilation of src/3rdparty/genie for some reason
+  makeFlags = [ "ARCH=" ];
+
+  meta = {
+    description = "Port of MAME to libretro";
+    homepage = "https://github.com/libretro/mame";
+    license = with lib.licenses; [
+      bsd3
+      gpl2Plus
+    ];
+  };
+}
