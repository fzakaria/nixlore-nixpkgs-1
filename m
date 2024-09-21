From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] skia: 124-unstable-2024-05-22 -> 129-unstable-2024-09-18
Date: Sat, 21 Sep 2024 16:10:58 +0000
Message-ID: <343535.patch.af46c5cc90be@nixpkgs.nixlore.dev>
In-Reply-To: <343535@nixpkgs.nixlore.dev>
References: <343535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343535/commits/af46c5cc90be31e0d672c0c7bedfc79814258e70
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sk/skia/export-SkFontMgr_New_FontConfig.patch   | 12 ------------
 pkgs/by-name/sk/skia/package.nix                    | 13 +++----------
 2 files changed, 3 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/sk/skia/export-SkFontMgr_New_FontConfig.patch

diff --git a/pkgs/by-name/sk/skia/export-SkFontMgr_New_FontConfig.patch b/pkgs/by-name/sk/skia/export-SkFontMgr_New_FontConfig.patch
deleted file mode 100644
index 1609e7347fde..000000000000
--- a/pkgs/by-name/sk/skia/export-SkFontMgr_New_FontConfig.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/ports/SkFontMgr_fontconfig.cpp b/src/ports/SkFontMgr_fontconfig.cpp
-index 7d6fd62..2cca01d 100644
---- a/src/ports/SkFontMgr_fontconfig.cpp
-+++ b/src/ports/SkFontMgr_fontconfig.cpp
-@@ -16,6 +16,7 @@
- #include "include/core/SkString.h"
- #include "include/core/SkTypeface.h"
- #include "include/core/SkTypes.h"
-+#include "include/ports/SkFontMgr_fontconfig.h"
- #include "include/private/base/SkDebug.h"
- #include "include/private/base/SkMutex.h"
- #include "include/private/base/SkTArray.h"
diff --git a/pkgs/by-name/sk/skia/package.nix b/pkgs/by-name/sk/skia/package.nix
index 6c70e99bb2fb..a6972b628bd8 100644
--- a/pkgs/by-name/sk/skia/package.nix
+++ b/pkgs/by-name/sk/skia/package.nix
@@ -26,22 +26,15 @@ stdenv.mkDerivation (finalAttrs: {
   # Version from https://skia.googlesource.com/skia/+/refs/heads/main/RELEASE_NOTES.md
   # or https://chromiumdash.appspot.com/releases
   # plus date of the tip of the corresponding chrome/m$version branch
-  version = "124-unstable-2024-05-22";
+  version = "129-unstable-2024-09-18";
 
   src = fetchgit {
     url = "https://skia.googlesource.com/skia.git";
     # Tip of the chrome/m$version branch
-    rev = "a747f7ea37db6ea3871816dbaf2eb41b5776c826";
-    hash = "sha256-zHfv4OZK/nVJc2rl+dBSCc4f6qndpAKcFZtThw06+LY=";
+    rev = "dda581d538cb6532cda841444e7b4ceacde01ec9";
+    hash = "sha256-NZiZFsABebugszpYsBusVlTYnYda+xDIpT05cZ8Jals=";
   };
 
-  patches = [
-    # Package ladybird uses SkFontMgr_New_FontConfig, but this version of skia
-    # does not export it.
-    # https://skia.googlesource.com/skia/+/4bf56844d4a661d7317882cc545ecd978715a11e%5E!/?
-    ./export-SkFontMgr_New_FontConfig.patch
-  ];
-
   postPatch = ''
     # System zlib detection bug workaround
     substituteInPlace BUILD.gn \
