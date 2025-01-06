From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] manaplus: move to pkgs/by-name
Date: Mon, 06 Jan 2025 18:25:39 +0000
Message-ID: <371516.patch.87cbb4718a4b@nixpkgs.nixlore.dev>
In-Reply-To: <371516@nixpkgs.nixlore.dev>
References: <371516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371516/commits/87cbb4718a4b4db3984e47e15d8f931993045c13
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 31bd9d69ebf703640f18e610088d724d9367b1e2)
---
 ...ibxml2-const-ptr-and-missing-include.patch | 25 ++++++
 .../manaplus/0002-missing-ctime-include.patch | 30 +++++++
 pkgs/by-name/ma/manaplus/package.nix          | 79 +++++++++++++++++++
 ...ibxml2-const-ptr-and-missing-include.patch | 25 ------
 .../manaplus/0002-missing-ctime-include.patch | 30 -------
 pkgs/games/manaplus/default.nix               | 79 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 7 files changed, 134 insertions(+), 136 deletions(-)
 create mode 100644 pkgs/by-name/ma/manaplus/0001-libxml2-const-ptr-and-missing-include.patch
 create mode 100644 pkgs/by-name/ma/manaplus/0002-missing-ctime-include.patch
 create mode 100644 pkgs/by-name/ma/manaplus/package.nix
 delete mode 100644 pkgs/games/manaplus/0001-libxml2-const-ptr-and-missing-include.patch
 delete mode 100644 pkgs/games/manaplus/0002-missing-ctime-include.patch
 delete mode 100644 pkgs/games/manaplus/default.nix

diff --git a/pkgs/by-name/ma/manaplus/0001-libxml2-const-ptr-and-missing-include.patch b/pkgs/by-name/ma/manaplus/0001-libxml2-const-ptr-and-missing-include.patch
new file mode 100644
index 000000000000..2d31c730dddc
--- /dev/null
+++ b/pkgs/by-name/ma/manaplus/0001-libxml2-const-ptr-and-missing-include.patch
@@ -0,0 +1,25 @@
+diff --git a/src/utils/dumplibs.cpp b/src/utils/dumplibs.cpp
+index 4215d6183..2d410f150 100644
+--- a/src/utils/dumplibs.cpp
++++ b/src/utils/dumplibs.cpp
+@@ -140,7 +140,7 @@ void dumpLibs()
+     LIBXML_TEST_VERSION
+ #endif  // LIBXML_TEST_VERSION
+ #ifdef ENABLE_LIBXML
+-    const char **xmlVersion = __xmlParserVersion();
++    const char * const *xmlVersion = __xmlParserVersion();
+     if (xmlVersion != nullptr)
+         logger->log(" libxml2: %s", *xmlVersion);
+ #endif  // ENABLE_LIBXML
+diff --git a/src/utils/xml/libxml.inc b/src/utils/xml/libxml.inc
+index c60abd095..cf4c845a9 100644
+--- a/src/utils/xml/libxml.inc
++++ b/src/utils/xml/libxml.inc
+@@ -24,6 +24,7 @@
+ 
+ #ifdef ENABLE_LIBXML
+ 
++#include <libxml/parser.h>
+ #include <libxml/xmlwriter.h>
+ 
+ __XML_XMLWRITER_H__
diff --git a/pkgs/by-name/ma/manaplus/0002-missing-ctime-include.patch b/pkgs/by-name/ma/manaplus/0002-missing-ctime-include.patch
new file mode 100644
index 000000000000..1b3b0d385758
--- /dev/null
+++ b/pkgs/by-name/ma/manaplus/0002-missing-ctime-include.patch
@@ -0,0 +1,30 @@
+diff --git a/src/progs/dyecmd/client.cpp b/src/progs/dyecmd/client.cpp
+index 6321da0d2..bb655519b 100644
+--- a/src/progs/dyecmd/client.cpp
++++ b/src/progs/dyecmd/client.cpp
+@@ -86,9 +86,7 @@ PRAGMA48(GCC diagnostic pop)
+ #include <sys/time.h>
+ #include "fs/specialfolder.h"
+ #undef ERROR
+-#endif  // WIN32
+-
+-#ifdef __clang__
++#else
+ #include <ctime>
+ #endif  // __clang__
+ 
+diff --git a/src/resources/wallpaper.cpp b/src/resources/wallpaper.cpp
+index 2df412b7d..1658e3d4a 100644
+--- a/src/resources/wallpaper.cpp
++++ b/src/resources/wallpaper.cpp
+@@ -37,9 +37,7 @@
+ 
+ #ifdef WIN32
+ #include <sys/time.h>
+-#endif  // WIN32
+-
+-#ifdef __clang__
++#else
+ #include <ctime>
+ #endif  // __clang__
+ 
diff --git a/pkgs/by-name/ma/manaplus/package.nix b/pkgs/by-name/ma/manaplus/package.nix
new file mode 100644
index 000000000000..e9ce75c4b051
--- /dev/null
+++ b/pkgs/by-name/ma/manaplus/package.nix
@@ -0,0 +1,79 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  SDL2,
+  SDL2_image,
+  SDL2_ttf,
+  SDL2_mixer,
+  SDL2_net,
+  SDL2_gfx,
+  zlib,
+  physfs,
+  curl,
+  libxml2,
+  libpng,
+  pkg-config,
+  libGL,
+  autoreconfHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "manaplus";
+  version = "2.1.3.17-unstable-2024-08-15";
+
+  src = fetchFromGitLab {
+    owner = "manaplus";
+    repo = "manaplus";
+    rev = "40ebe02e81b34f5b02ea682d2d470a20e7e63cfc";
+    sha256 = "sha256-OVmCqK8undrBKgY5bB2spezmYwWXnmrPlSpV5euortc=";
+  };
+
+  # The unstable version has this commit that fixes missing <cstdint> include:
+  # https://gitlab.com/manaplus/manaplus/-/commit/63912a8a6bfaecdb6b40d2a89191a2fb5af32906
+  patches = [
+    # https://gitlab.com/manaplus/manaplus/-/issues/33
+    ./0001-libxml2-const-ptr-and-missing-include.patch
+    # https://gitlab.com/manaplus/manaplus/-/issues/32
+    ./0002-missing-ctime-include.patch
+  ];
+
+  nativeBuildInputs = [
+    SDL2
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    SDL2
+    SDL2_gfx
+    SDL2_image
+    SDL2_mixer
+    SDL2_net
+    SDL2_ttf
+    curl
+    libGL
+    libpng
+    libxml2
+    physfs
+    zlib
+  ];
+
+  strictDeps = true;
+
+  configureFlags = [
+    (lib.withFeature true "sdl2")
+    (lib.withFeature false "dyecmd")
+    (lib.withFeature false "internalsdlgfx")
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    maintainers = [ ];
+    description = "Free OpenSource 2D MMORPG client";
+    homepage = "https://manaplus.org/";
+    license = lib.licenses.gpl2Plus;
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+})
diff --git a/pkgs/games/manaplus/0001-libxml2-const-ptr-and-missing-include.patch b/pkgs/games/manaplus/0001-libxml2-const-ptr-and-missing-include.patch
deleted file mode 100644
index 2d31c730dddc..000000000000
--- a/pkgs/games/manaplus/0001-libxml2-const-ptr-and-missing-include.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/src/utils/dumplibs.cpp b/src/utils/dumplibs.cpp
-index 4215d6183..2d410f150 100644
---- a/src/utils/dumplibs.cpp
-+++ b/src/utils/dumplibs.cpp
-@@ -140,7 +140,7 @@ void dumpLibs()
-     LIBXML_TEST_VERSION
- #endif  // LIBXML_TEST_VERSION
- #ifdef ENABLE_LIBXML
--    const char **xmlVersion = __xmlParserVersion();
-+    const char * const *xmlVersion = __xmlParserVersion();
-     if (xmlVersion != nullptr)
-         logger->log(" libxml2: %s", *xmlVersion);
- #endif  // ENABLE_LIBXML
-diff --git a/src/utils/xml/libxml.inc b/src/utils/xml/libxml.inc
-index c60abd095..cf4c845a9 100644
---- a/src/utils/xml/libxml.inc
-+++ b/src/utils/xml/libxml.inc
-@@ -24,6 +24,7 @@
- 
- #ifdef ENABLE_LIBXML
- 
-+#include <libxml/parser.h>
- #include <libxml/xmlwriter.h>
- 
- __XML_XMLWRITER_H__
diff --git a/pkgs/games/manaplus/0002-missing-ctime-include.patch b/pkgs/games/manaplus/0002-missing-ctime-include.patch
deleted file mode 100644
index 1b3b0d385758..000000000000
--- a/pkgs/games/manaplus/0002-missing-ctime-include.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff --git a/src/progs/dyecmd/client.cpp b/src/progs/dyecmd/client.cpp
-index 6321da0d2..bb655519b 100644
---- a/src/progs/dyecmd/client.cpp
-+++ b/src/progs/dyecmd/client.cpp
-@@ -86,9 +86,7 @@ PRAGMA48(GCC diagnostic pop)
- #include <sys/time.h>
- #include "fs/specialfolder.h"
- #undef ERROR
--#endif  // WIN32
--
--#ifdef __clang__
-+#else
- #include <ctime>
- #endif  // __clang__
- 
-diff --git a/src/resources/wallpaper.cpp b/src/resources/wallpaper.cpp
-index 2df412b7d..1658e3d4a 100644
---- a/src/resources/wallpaper.cpp
-+++ b/src/resources/wallpaper.cpp
-@@ -37,9 +37,7 @@
- 
- #ifdef WIN32
- #include <sys/time.h>
--#endif  // WIN32
--
--#ifdef __clang__
-+#else
- #include <ctime>
- #endif  // __clang__
- 
diff --git a/pkgs/games/manaplus/default.nix b/pkgs/games/manaplus/default.nix
deleted file mode 100644
index e9ce75c4b051..000000000000
--- a/pkgs/games/manaplus/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  SDL2,
-  SDL2_image,
-  SDL2_ttf,
-  SDL2_mixer,
-  SDL2_net,
-  SDL2_gfx,
-  zlib,
-  physfs,
-  curl,
-  libxml2,
-  libpng,
-  pkg-config,
-  libGL,
-  autoreconfHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "manaplus";
-  version = "2.1.3.17-unstable-2024-08-15";
-
-  src = fetchFromGitLab {
-    owner = "manaplus";
-    repo = "manaplus";
-    rev = "40ebe02e81b34f5b02ea682d2d470a20e7e63cfc";
-    sha256 = "sha256-OVmCqK8undrBKgY5bB2spezmYwWXnmrPlSpV5euortc=";
-  };
-
-  # The unstable version has this commit that fixes missing <cstdint> include:
-  # https://gitlab.com/manaplus/manaplus/-/commit/63912a8a6bfaecdb6b40d2a89191a2fb5af32906
-  patches = [
-    # https://gitlab.com/manaplus/manaplus/-/issues/33
-    ./0001-libxml2-const-ptr-and-missing-include.patch
-    # https://gitlab.com/manaplus/manaplus/-/issues/32
-    ./0002-missing-ctime-include.patch
-  ];
-
-  nativeBuildInputs = [
-    SDL2
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    SDL2
-    SDL2_gfx
-    SDL2_image
-    SDL2_mixer
-    SDL2_net
-    SDL2_ttf
-    curl
-    libGL
-    libpng
-    libxml2
-    physfs
-    zlib
-  ];
-
-  strictDeps = true;
-
-  configureFlags = [
-    (lib.withFeature true "sdl2")
-    (lib.withFeature false "dyecmd")
-    (lib.withFeature false "internalsdlgfx")
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    maintainers = [ ];
-    description = "Free OpenSource 2D MMORPG client";
-    homepage = "https://manaplus.org/";
-    license = lib.licenses.gpl2Plus;
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0d32aa9af0ac..34a9e8404fc0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17062,8 +17062,6 @@ with pkgs;
     openjfx = openjfx21;
   };
 
-  manaplus = callPackage ../games/manaplus { };
-
   mindustry-wayland = callPackage ../by-name/mi/mindustry/package.nix {
     enableWayland = true;
   };
