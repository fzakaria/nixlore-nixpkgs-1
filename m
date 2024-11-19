From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/93] libretro.dolphin: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:41 +0000
Message-ID: <357228.patch.41a7b6c5a85d@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/41a7b6c5a85df48d9950a5941955cc5d7a585414
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 29 +-------
 .../emulators/retroarch/cores/dolphin.nix     | 71 +++++++++++++++++++
 2 files changed, 72 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/dolphin.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 5e48a73e9ca1..beb5c8393f68 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -133,34 +133,7 @@ lib.makeScope newScope (self: rec {
 
   desmume2015 = self.callPackage ./cores/desmume2015.nix {  };
 
-  dolphin = mkLibretroCore {
-    core = "dolphin";
-    extraNativeBuildInputs = [ cmake curl pkg-config ];
-    extraBuildInputs = [
-      libGLU
-      libGL
-      pcre
-      sfml
-      gettext
-      hidapi
-      libevdev
-      udev
-    ] ++ (with xorg; [ libSM libX11 libXi libpthreadstubs libxcb xcbutil libXext libXrandr libXinerama libXxf86vm ]);
-    makefile = "Makefile";
-    cmakeFlags = [
-      "-DLIBRETRO=ON"
-      "-DLIBRETRO_STATIC=1"
-      "-DENABLE_QT=OFF"
-      "-DENABLE_LTO=OFF"
-      "-DUSE_UPNP=OFF"
-      "-DUSE_DISCORD_PRESENCE=OFF"
-    ];
-    dontUseCmakeBuildDir = true;
-    meta = {
-      description = "Port of Dolphin to libretro";
-      license = lib.licenses.gpl2Plus;
-    };
-  };
+  dolphin = self.callPackage ./cores/dolphin.nix {  };
 
   dosbox = mkLibretroCore {
     core = "dosbox";
diff --git a/pkgs/applications/emulators/retroarch/cores/dolphin.nix b/pkgs/applications/emulators/retroarch/cores/dolphin.nix
new file mode 100644
index 000000000000..f73ecff6c673
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/dolphin.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  fetchFromGitHub,
+  cmake,
+  curl,
+  gettext,
+  hidapi,
+  libGL,
+  libGLU,
+  libevdev,
+  mkLibretroCore,
+  pcre,
+  pkg-config,
+  sfml,
+  udev,
+  xorg,
+}:
+mkLibretroCore {
+  core = "dolphin";
+  version = "unstable-2024-04-19";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "dolphin";
+    rev = "89a4df725d4eb24537728f7d655cddb1add25c18";
+    hash = "sha256-f9O3//EuoCSPQC7GWmf0EzAEpjoKof30kIDBCDw0dbs=";
+  };
+
+  extraNativeBuildInputs = [
+    cmake
+    curl
+    pkg-config
+  ];
+  extraBuildInputs = [
+    gettext
+    hidapi
+    libGL
+    libGLU
+    libevdev
+    pcre
+    sfml
+    udev
+    xorg.libSM
+    xorg.libX11
+    xorg.libXext
+    xorg.libXi
+    xorg.libXinerama
+    xorg.libXrandr
+    xorg.libXxf86vm
+    xorg.libpthreadstubs
+    xorg.libxcb
+    xorg.xcbutil
+  ];
+
+  makefile = "Makefile";
+  cmakeFlags = [
+    "-DLIBRETRO=ON"
+    "-DLIBRETRO_STATIC=1"
+    "-DENABLE_QT=OFF"
+    "-DENABLE_LTO=OFF"
+    "-DUSE_UPNP=OFF"
+    "-DUSE_DISCORD_PRESENCE=OFF"
+  ];
+  dontUseCmakeBuildDir = true;
+
+  meta = {
+    description = "Port of Dolphin to libretro";
+    homepage = "https://github.com/libretro/dolphin";
+    license = lib.licenses.gpl2Plus;
+  };
+}
