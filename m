From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cantor: nixfmt
Date: Tue, 22 Oct 2024 12:01:18 +0000
Message-ID: <350470.patch.ac156c8a50d5@nixpkgs.nixlore.dev>
In-Reply-To: <350470@nixpkgs.nixlore.dev>
References: <350470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350470/commits/ac156c8a50d57b103ab4f9c3ad32767fe6d23a4d
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/cantor.nix | 157 +++++++++++++++++--------------
 1 file changed, 86 insertions(+), 71 deletions(-)

diff --git a/pkgs/applications/kde/cantor.nix b/pkgs/applications/kde/cantor.nix
index 1805ed8a5234..d98b4e8d6181 100644
--- a/pkgs/applications/kde/cantor.nix
+++ b/pkgs/applications/kde/cantor.nix
@@ -1,46 +1,55 @@
-{ lib
-, mkDerivation
+{
+  lib,
+  mkDerivation,
 
-, cmake
-, extra-cmake-modules
-, makeWrapper
-, shared-mime-info
+  cmake,
+  extra-cmake-modules,
+  makeWrapper,
+  shared-mime-info,
 
-, qtbase
-, qtsvg
-, qttools
-, qtwebengine
-, qtxmlpatterns
+  qtbase,
+  qtsvg,
+  qttools,
+  qtwebengine,
+  qtxmlpatterns,
 
-, poppler
+  poppler,
 
-, karchive
-, kcompletion
-, kconfig
-, kcoreaddons
-, kcrash
-, kdoctools
-, ki18n
-, kiconthemes
-, kio
-, knewstuff
-, kparts
-, kpty
-, ktexteditor
-, ktextwidgets
-, kxmlgui
-, syntax-highlighting
+  karchive,
+  kcompletion,
+  kconfig,
+  kcoreaddons,
+  kcrash,
+  kdoctools,
+  ki18n,
+  kiconthemes,
+  kio,
+  knewstuff,
+  kparts,
+  kpty,
+  ktexteditor,
+  ktextwidgets,
+  kxmlgui,
+  syntax-highlighting,
 
-, libspectre
+  libspectre,
 
-# Backends. Set to null if you want to omit from the build
-, withAnalitza ? true, analitza
-, wtihJulia ? true, julia
-, withQalculate ? true, libqalculate
-, withLua ? true, luajit
-, withPython ? true, python3
-, withR ? true, R
-, withSage ? true, sage, sage-with-env ? sage.with-env
+  # Backends. Set to null if you want to omit from the build
+  withAnalitza ? true,
+  analitza,
+  wtihJulia ? true,
+  julia,
+  withQalculate ? true,
+  libqalculate,
+  withLua ? true,
+  luajit,
+  withPython ? true,
+  python3,
+  withR ? true,
+  R,
+  withSage ? true,
+  sage,
+  sage-with-env ? sage.with-env,
 }:
 
 mkDerivation {
@@ -54,42 +63,42 @@ mkDerivation {
     qttools
   ];
 
-  buildInputs = [
-    qtbase
-    qtsvg
-    qtwebengine
-    qtxmlpatterns
+  buildInputs =
+    [
+      qtbase
+      qtsvg
+      qtwebengine
+      qtxmlpatterns
 
-    poppler
+      poppler
 
-    karchive
-    kcompletion
-    kconfig
-    kcoreaddons
-    kcrash
-    kdoctools
-    ki18n
-    kiconthemes
-    kio
-    knewstuff
-    kparts
-    kpty
-    ktexteditor
-    ktextwidgets
-    kxmlgui
-    syntax-highlighting
+      karchive
+      kcompletion
+      kconfig
+      kcoreaddons
+      kcrash
+      kdoctools
+      ki18n
+      kiconthemes
+      kio
+      knewstuff
+      kparts
+      kpty
+      ktexteditor
+      ktextwidgets
+      kxmlgui
+      syntax-highlighting
 
-    libspectre
-  ]
-  # backends
-  ++ lib.optional withAnalitza analitza
-  ++ lib.optional wtihJulia julia
-  ++ lib.optional withQalculate libqalculate
-  ++ lib.optional withLua luajit
-  ++ lib.optional withPython python3
-  ++ lib.optional withR R
-  ++ lib.optional withSage sage-with-env
-  ;
+      libspectre
+    ]
+    # backends
+    ++ lib.optional withAnalitza analitza
+    ++ lib.optional wtihJulia julia
+    ++ lib.optional withQalculate libqalculate
+    ++ lib.optional withLua luajit
+    ++ lib.optional withPython python3
+    ++ lib.optional withR R
+    ++ lib.optional withSage sage-with-env;
 
   qtWrapperArgs = [
     "--prefix PATH : ${placeholder "out"}/bin"
@@ -101,7 +110,13 @@ mkDerivation {
   meta = with lib; {
     description = "Front end to powerful mathematics and statistics packages";
     homepage = "https://cantor.kde.org/";
-    license = with licenses; [ bsd3 cc0 gpl2Only gpl2Plus gpl3Only ];
+    license = with licenses; [
+      bsd3
+      cc0
+      gpl2Only
+      gpl2Plus
+      gpl3Only
+    ];
     maintainers = with maintainers; [ hqurve ];
   };
 }
