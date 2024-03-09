From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmic-qt: refactor
Date: Sat, 09 Mar 2024 15:51:37 +0000
Message-ID: <294522.patch.a47a4508b3ac@nixpkgs.nixlore.dev>
In-Reply-To: <294522@nixpkgs.nixlore.dev>
References: <294522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294522/commits/a47a4508b3ac5f377ac280ffdb1848106097dc79
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- bring uniformity to variants set
- set sourceRoot
- intern libsForQt5
- migrate to by-name
---
 pkgs/by-name/gm/gmic-qt/package.nix     | 138 +++++++++++++++++++++++
 pkgs/tools/graphics/gmic-qt/default.nix | 143 ------------------------
 pkgs/top-level/all-packages.nix         |   2 -
 3 files changed, 138 insertions(+), 145 deletions(-)
 create mode 100644 pkgs/by-name/gm/gmic-qt/package.nix
 delete mode 100644 pkgs/tools/graphics/gmic-qt/default.nix

diff --git a/pkgs/by-name/gm/gmic-qt/package.nix b/pkgs/by-name/gm/gmic-qt/package.nix
new file mode 100644
index 000000000000..abc2c4d0f037
--- /dev/null
+++ b/pkgs/by-name/gm/gmic-qt/package.nix
@@ -0,0 +1,138 @@
+{ lib
+, cimg
+, cmake
+, coreutils
+, curl
+, fetchzip
+, fftw
+, gimp
+, gimpPlugins
+, gmic
+, gnugrep
+, gnused
+, graphicsmagick
+, libjpeg
+, libpng
+, libsForQt5
+, libtiff
+, ninja
+, nix-update
+, openexr
+, pkg-config
+, stdenv
+, writeShellScript
+, zlib
+, variant ? "standalone"
+}:
+
+let
+  variants = {
+    gimp = {
+      extraDeps = [
+        gimp
+        gimp.gtk
+      ];
+      description = "GIMP plugin for the G'MIC image processing framework";
+    };
+
+    standalone = {
+      extraDeps = []; # Just to keep uniformity and avoid test-for-null
+      description = "Versatile front-end to the image processing framework G'MIC";
+    };
+  };
+
+in
+
+assert lib.assertMsg
+  (builtins.hasAttr variant variants)
+  "gmic-qt variant \"${variant}\" is not supported. Please use one of ${lib.concatStringsSep ", " (builtins.attrNames variants)}.";
+
+assert lib.assertMsg
+  (builtins.all (d: d != null) variants.${variant}.extraDeps)
+  "gmic-qt variant \"${variant}\" is missing one of its dependencies.";
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gmic-qt${lib.optionalString (variant != "standalone") "-${variant}"}";
+  version = "3.3.4";
+
+  src = fetchzip {
+    url = "https://gmic.eu/files/source/gmic_${finalAttrs.version}.tar.gz";
+    hash = "sha256-/Hh5yzH//i01kyeoqETokvsKUOcY2iZsiYJBEmgw1rU=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/gmic-qt";
+
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.wrapQtAppsHook
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    curl
+    fftw
+    gmic
+    graphicsmagick
+    libjpeg
+    libpng
+    libtiff
+    openexr
+    zlib
+  ] ++ (with libsForQt5; [
+    qtbase
+    qttools
+  ]) ++ variants.${variant}.extraDeps;
+
+  postPatch = ''
+    patchShebangs \
+      translations/filters/csv2ts.sh \
+      translations/lrelease.sh
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_DYNAMIC_LINKING" true)
+    (lib.cmakeBool "ENABLE_SYSTEM_GMIC" true)
+    (lib.cmakeFeature "GMIC_QT_HOST" (if variant == "standalone" then "none" else variant))
+  ];
+
+  postFixup = lib.optionalString (variant == "gimp") ''
+    echo "wrapping $out/${gimp.targetPluginDir}/gmic_gimp_qt/gmic_gimp_qt"
+    wrapQtApp "$out/${gimp.targetPluginDir}/gmic_gimp_qt/gmic_gimp_qt"
+  '';
+
+  passthru = {
+    tests = {
+      # They need to be update in lockstep.
+      gimp-plugin = gimpPlugins.gmic;
+      inherit cimg gmic;
+    };
+
+    updateScript = writeShellScript "gmic-qt-update-script" ''
+      set -euo pipefail
+
+      export PATH="${lib.makeBinPath [ coreutils curl gnugrep gnused nix-update ]}:$PATH"
+
+      latestVersion=$(curl 'https://gmic.eu/files/source/' \
+                       | grep -E 'gmic_[^"]+\.tar\.gz' \
+                       | sed -E 's/.+<a href="gmic_([^"]+)\.tar\.gz".+/\1/g' \
+                       | sort --numeric-sort --reverse | head -n1)
+
+      if [[ '${finalAttrs.version}' = "$latestVersion" ]]; then
+          echo "The new version same as the old version."
+          exit 0
+      fi
+
+      nix-update --version "$latestVersion"
+    '';
+  };
+
+  meta = {
+    homepage = "http://gmic.eu/";
+    inherit (variants.${variant}) description;
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "gmic_qt";
+    maintainers = with lib.maintainers; [ AndersonTorres lilyinstarlight ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/tools/graphics/gmic-qt/default.nix b/pkgs/tools/graphics/gmic-qt/default.nix
deleted file mode 100644
index 9ae0454ccd5a..000000000000
--- a/pkgs/tools/graphics/gmic-qt/default.nix
+++ /dev/null
@@ -1,143 +0,0 @@
-{ lib
-, stdenv
-, fetchzip
-, cimg
-, cmake
-, coreutils
-, curl
-, fftw
-, gimp
-, gimpPlugins
-, gmic
-, gnugrep
-, gnused
-, graphicsmagick
-, libjpeg
-, libpng
-, libtiff
-, ninja
-, nix-update
-, openexr
-, pkg-config
-, qtbase
-, qttools
-, wrapQtAppsHook
-, writeShellScript
-, zlib
-, variant ? "standalone"
-}:
-
-let
-  variants = {
-    gimp = {
-      extraDeps = [
-        gimp
-        gimp.gtk
-      ];
-      description = "GIMP plugin for the G'MIC image processing framework";
-    };
-
-    standalone = {
-      description = "Versatile front-end to the image processing framework G'MIC";
-    };
-  };
-
-in
-
-assert lib.assertMsg
-  (builtins.hasAttr variant variants)
-  "gmic-qt variant \"${variant}\" is not supported. Please use one of ${lib.concatStringsSep ", " (builtins.attrNames variants)}.";
-
-assert lib.assertMsg
-  (builtins.all (d: d != null) variants.${variant}.extraDeps or [])
-  "gmic-qt variant \"${variant}\" is missing one of its dependencies.";
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gmic-qt${lib.optionalString (variant != "standalone") "-${variant}"}";
-  version = "3.3.4";
-
-  src = fetchzip {
-    url = "https://gmic.eu/files/source/gmic_${finalAttrs.version}.tar.gz";
-    hash = "sha256-/Hh5yzH//i01kyeoqETokvsKUOcY2iZsiYJBEmgw1rU=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    ninja
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    gmic
-    qtbase
-    qttools
-    fftw
-    zlib
-    libjpeg
-    libtiff
-    libpng
-    openexr
-    graphicsmagick
-    curl
-  ] ++ variants.${variant}.extraDeps or [];
-
-  preConfigure = ''
-    cd gmic-qt
-  '';
-
-  postPatch = ''
-    patchShebangs \
-      translations/filters/csv2ts.sh \
-      translations/lrelease.sh
-  '';
-
-  cmakeFlags = [
-    (lib.cmakeFeature "GMIC_QT_HOST" (if variant == "standalone" then "none" else variant))
-    (lib.cmakeBool "ENABLE_SYSTEM_GMIC" true)
-    (lib.cmakeBool "ENABLE_DYNAMIC_LINKING" true)
-  ];
-
-  postFixup = lib.optionalString (variant == "gimp") ''
-    echo "wrapping $out/${gimp.targetPluginDir}/gmic_gimp_qt/gmic_gimp_qt"
-    wrapQtApp "$out/${gimp.targetPluginDir}/gmic_gimp_qt/gmic_gimp_qt"
-  '';
-
-  passthru = {
-    tests = {
-      gimp-plugin = gimpPlugins.gmic;
-      # Needs to update them all in lockstep.
-      inherit cimg gmic;
-    };
-
-    updateScript = writeShellScript "gmic-qt-update-script" ''
-      set -euo pipefail
-
-      export PATH="${lib.makeBinPath [ coreutils curl gnugrep gnused nix-update ]}:$PATH"
-
-      latestVersion=$(curl 'https://gmic.eu/files/source/' \
-                       | grep -E 'gmic_[^"]+\.tar\.gz' \
-                       | sed -E 's/.+<a href="gmic_([^"]+)\.tar\.gz".+/\1/g' \
-                       | sort --numeric-sort --reverse | head -n1)
-
-      if [[ '${finalAttrs.version}' = "$latestVersion" ]]; then
-          echo "The new version same as the old version."
-          exit 0
-      fi
-
-      nix-update --version "$latestVersion"
-    '';
-  };
-
-  meta = {
-    homepage = "http://gmic.eu/";
-    inherit (variants.${variant}) description;
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "gmic_qt";
-    maintainers = [
-      lib.maintainers.AndersonTorres
-      lib.maintainers.lilyinstarlight
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ce91dce059ca..1456ceb610e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5528,8 +5528,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
 
-  gmic-qt = libsForQt5.callPackage ../tools/graphics/gmic-qt { };
-
   gpg-tui = callPackage ../tools/security/gpg-tui {
     inherit (darwin.apple_sdk.frameworks) AppKit Foundation;
     inherit (darwin) libobjc libresolv;
