From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/93] libretro.pcsx2: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:23:20 +0000
Message-ID: <357228.patch.bbb92a0b2700@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/bbb92a0b2700def4c2dc9bf769d5eec85c8376d9
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 37 +----------
 .../emulators/retroarch/cores/pcsx2.nix       | 64 +++++++++++++++++++
 2 files changed, 65 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/pcsx2.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 65c6a342dde3..c0b1919c4bc3 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -211,42 +211,7 @@ lib.makeScope newScope (self: rec {
 
   parallel-n64 = self.callPackage ./cores/parallel-n64.nix {  };
 
-  pcsx2 = mkLibretroCore {
-    core = "pcsx2";
-    extraNativeBuildInputs = [
-      cmake
-      gettext
-      pkg-config
-    ];
-    extraBuildInputs = [
-      libaio
-      libGL
-      libGLU
-      libpcap
-      libpng
-      libxml2
-      xz
-      xxd
-    ];
-    makefile = "Makefile";
-    cmakeFlags = [ "-DLIBRETRO=ON" ];
-    # remove ccache
-    postPatch = ''
-      substituteInPlace CMakeLists.txt --replace "ccache" ""
-    '';
-    postBuild = "cd pcsx2";
-    # causes redefinition of _FORTIFY_SOURCE
-    hardeningDisable = [ "fortify3" ];
-    # FIXME: multiple build errors with GCC13.
-    # Unlikely to be fixed until we switch to libretro/pcsx2 that is a more
-    # up-to-date port (but still WIP).
-    stdenv = gcc12Stdenv;
-    meta = {
-      description = "Port of PCSX2 to libretro";
-      license = lib.licenses.gpl3Plus;
-      platforms = lib.platforms.x86;
-    };
-  };
+  pcsx2 = self.callPackage ./cores/pcsx2.nix {  };
 
   pcsx-rearmed = mkLibretroCore {
     core = "pcsx_rearmed";
diff --git a/pkgs/applications/emulators/retroarch/cores/pcsx2.nix b/pkgs/applications/emulators/retroarch/cores/pcsx2.nix
new file mode 100644
index 000000000000..d24311b4df62
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/pcsx2.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  gcc12Stdenv,
+  gettext,
+  libGL,
+  libGLU,
+  libaio,
+  libpcap,
+  libpng,
+  libxml2,
+  mkLibretroCore,
+  pkg-config,
+  xxd,
+  xz,
+}:
+mkLibretroCore {
+  core = "pcsx2";
+  version = "unstable-2023-01-30";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "lrps2";
+    rev = "f3c8743d6a42fe429f703b476fecfdb5655a98a9";
+    hash = "sha256-0piCNWX7QbZ58KyTlWp4h1qLxXpi1z6ML8sBHMTvCY4=";
+  };
+
+  extraNativeBuildInputs = [
+    cmake
+    gettext
+    pkg-config
+  ];
+  extraBuildInputs = [
+    libaio
+    libGL
+    libGLU
+    libpcap
+    libpng
+    libxml2
+    xz
+    xxd
+  ];
+  makefile = "Makefile";
+  cmakeFlags = [ "-DLIBRETRO=ON" ];
+  # remove ccache
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail "ccache" ""
+  '';
+  postBuild = "cd pcsx2";
+  # causes redefinition of _FORTIFY_SOURCE
+  hardeningDisable = [ "fortify3" ];
+  # FIXME: multiple build errors with GCC13.
+  # Unlikely to be fixed until we switch to libretro/pcsx2 that is a more
+  # up-to-date port (but still WIP).
+  stdenv = gcc12Stdenv;
+
+  meta = {
+    description = "Port of PCSX2 to libretro";
+    homepage = "https://github.com/libretro/lrps2";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.x86;
+  };
+}
