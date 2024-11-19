From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/93] libretro.easyrpg: move to retroarch/cores
Date: Tue, 19 Nov 2024 11:22:44 +0000
Message-ID: <357228.patch.980add9eb94d@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/980add9eb94d5e51796e7868f4f5c91d0d9f9946
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/retroarch/cores.nix             | 26 +------
 .../emulators/retroarch/cores/easyrpg.nix     | 75 +++++++++++++++++++
 2 files changed, 76 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/applications/emulators/retroarch/cores/easyrpg.nix

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 627f8e0c1f45..e8f6369c6d4f 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -139,31 +139,7 @@ lib.makeScope newScope (self: rec {
 
   dosbox-pure = self.callPackage ./cores/dosbox-pure.nix {  };
 
-  easyrpg = mkLibretroCore {
-    core = "easyrpg";
-    extraNativeBuildInputs = [ cmake pkg-config ];
-    extraBuildInputs = [ fmt freetype harfbuzz liblcf libpng libsndfile libvorbis libxmp mpg123 opusfile pcre pixman speexdsp ];
-    patches = [
-      # The following patch is shared with easyrpg-player.
-      # Update when new versions of liblcf and easyrpg-player are released.
-      # See pkgs/games/easyrpg-player/default.nix for details.
-      (fetchpatch {
-        name = "0001-Fix-building-with-fmtlib-10.patch";
-        url = "https://github.com/EasyRPG/Player/commit/ab6286f6d01bada649ea52d1f0881dde7db7e0cf.patch";
-        hash = "sha256-GdSdVFEG1OJCdf2ZIzTP+hSrz+ddhTMBvOPjvYQHy54=";
-      })
-    ];
-    cmakeFlags = [
-      "-DBUILD_SHARED_LIBS=ON"
-      "-DPLAYER_TARGET_PLATFORM=libretro"
-      "-DCMAKE_INSTALL_DATADIR=${placeholder "out"}/share"
-    ];
-    makefile = "Makefile";
-    meta = {
-      description = "EasyRPG Player libretro port";
-      license = lib.licenses.gpl3Only;
-    };
-  };
+  easyrpg = self.callPackage ./cores/easyrpg.nix {  };
 
   eightyone = mkLibretroCore {
     core = "81";
diff --git a/pkgs/applications/emulators/retroarch/cores/easyrpg.nix b/pkgs/applications/emulators/retroarch/cores/easyrpg.nix
new file mode 100644
index 000000000000..d28a571ba576
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/cores/easyrpg.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  fetchFromGitHub,
+  cmake,
+  fetchpatch,
+  fmt,
+  freetype,
+  harfbuzz,
+  liblcf,
+  libpng,
+  libsndfile,
+  libvorbis,
+  libxmp,
+  mkLibretroCore,
+  mpg123,
+  opusfile,
+  pcre,
+  pixman,
+  pkg-config,
+  speexdsp,
+}:
+mkLibretroCore {
+  core = "easyrpg";
+  version = "0.8-unstable-2023-04-29";
+
+  src = fetchFromGitHub {
+    owner = "EasyRPG";
+    repo = "Player";
+    rev = "f8e41f43b619413f95847536412b56f85307d378";
+    hash = "sha256-nvWM4czTv/GxY9raomBEn7dmKBeLtSA9nvjMJxc3Q8s=";
+    fetchSubmodules = true;
+  };
+
+  extraNativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  extraBuildInputs = [
+    fmt
+    freetype
+    harfbuzz
+    liblcf
+    libpng
+    libsndfile
+    libvorbis
+    libxmp
+    mpg123
+    opusfile
+    pcre
+    pixman
+    speexdsp
+  ];
+  patches = [
+    # The following patch is shared with easyrpg-player.
+    # Update when new versions of liblcf and easyrpg-player are released.
+    # See easyrpg-player expression for details.
+    (fetchpatch {
+      name = "0001-Fix-building-with-fmtlib-10.patch";
+      url = "https://github.com/EasyRPG/Player/commit/ab6286f6d01bada649ea52d1f0881dde7db7e0cf.patch";
+      hash = "sha256-GdSdVFEG1OJCdf2ZIzTP+hSrz+ddhTMBvOPjvYQHy54=";
+    })
+  ];
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+    "-DPLAYER_TARGET_PLATFORM=libretro"
+    "-DCMAKE_INSTALL_DATADIR=${placeholder "out"}/share"
+  ];
+  makefile = "Makefile";
+
+  meta = {
+    description = "EasyRPG Player libretro port";
+    homepage = "https://github.com/EasyRPG/Player";
+    license = lib.licenses.gpl3Only;
+  };
+}
