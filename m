From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/93] libretro.desmume2015: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:40 +0000
Message-ID: <357228.patch.a9249a3beac1@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/a9249a3beac10bb566b6c9ea56d8ff8ec146b92d
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 12 +-----
 .../emulators/retroarch/cores/desmume2015.nix | 40 +++++++++++++++++++
 2 files changed, 41 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/desmume2015.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 3a1603af73a4..5e48a73e9ca1 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -131,17 +131,7 @@ lib.makeScope newScope (self: rec {
 
   desmume = self.callPackage ./cores/desmume.nix {  };
 
-  desmume2015 = mkLibretroCore {
-    core = "desmume2015";
-    extraBuildInputs = [ libpcap libGLU libGL xorg.libX11 ];
-    makeFlags = lib.optional stdenv.hostPlatform.isAarch32 "platform=armv-unix"
-      ++ lib.optional (!stdenv.hostPlatform.isx86) "DESMUME_JIT=0";
-    preBuild = "cd desmume";
-    meta = {
-      description = "Port of DeSmuME ~2015 to libretro";
-      license = lib.licenses.gpl2Plus;
-    };
-  };
+  desmume2015 = self.callPackage ./cores/desmume2015.nix {  };
 
   dolphin = mkLibretroCore {
     core = "dolphin";
diff --git a/pkgs/applications/emulators/retroarch/cores/desmume2015.nix b/pkgs/applications/emulators/retroarch/cores/desmume2015.nix
new file mode 100644
index 000000000000..af9f8870d846
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/desmume2015.nix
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
+  core = "desmume2015";
+  version = "unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "desmume2015";
+    rev = "af397ff3d1f208c27f3922cc8f2b8e08884ba893";
+    hash = "sha256-kEb+og4g7rJvCinBZKcb42geZO6W8ynGsTG9yqYgI+U=";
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
+  preBuild = "cd desmume";
+
+  meta = {
+    description = "Port of DeSmuME ~2015 to libretro";
+    homepage = "https://github.com/libretro/desmume2015";
+    license = lib.licenses.gpl2Plus;
+  };
+}
