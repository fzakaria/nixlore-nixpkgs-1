From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] kdePackages.extra-cmake-modules: propagate qdoc by default
Date: Fri, 13 Jun 2025 20:06:18 +0000
Message-ID: <416534.patch.a9b16de0665b@nixpkgs.nixlore.dev>
In-Reply-To: <416534@nixpkgs.nixlore.dev>
References: <416534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416534/commits/a9b16de0665b88d0d428e513a33144bdb865732c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of things hard-require the ECM bits that use it now.

Due to some cursed interaction between Qt's use of cmake and our
strictDeps patch, this makes a bunch of builds fall over until
things are moved (or, in some cases, copied) to nativeBuildInputs.

Disabling strictDeps makes things build, but starts leaking build-deps
into the final outputs via the ecm-hook wrapper, so just ADD ALL THE THINGS
for now, and hopefully we can figure out how to do this properly later.
---
 .../frameworks/extra-cmake-modules/default.nix  |  8 ++++++--
 pkgs/kde/frameworks/karchive/default.nix        |  6 +-----
 pkgs/kde/frameworks/kauth/default.nix           |  7 +------
 pkgs/kde/frameworks/kbookmarks/default.nix      |  7 +------
 pkgs/kde/frameworks/kcodecs/default.nix         |  2 --
 pkgs/kde/frameworks/kcompletion/default.nix     |  7 +------
 pkgs/kde/frameworks/kconfig/default.nix         |  2 --
 pkgs/kde/frameworks/kcoreaddons/default.nix     |  2 --
 pkgs/kde/frameworks/kdbusaddons/default.nix     |  7 +------
 pkgs/kde/frameworks/kdnssd/default.nix          |  2 --
 pkgs/kde/frameworks/kglobalaccel/default.nix    |  7 +------
 pkgs/kde/frameworks/kholidays/default.nix       |  2 --
 pkgs/kde/frameworks/kirigami/default.nix        |  8 ++------
 pkgs/kde/frameworks/kitemviews/default.nix      |  7 +------
 pkgs/kde/frameworks/kjobwidgets/default.nix     |  6 +-----
 pkgs/kde/frameworks/knotifications/default.nix  |  2 --
 .../frameworks/kstatusnotifieritem/default.nix  |  6 +-----
 pkgs/kde/frameworks/ktexteditor/default.nix     |  2 ++
 pkgs/kde/frameworks/ktextwidgets/default.nix    |  6 +-----
 pkgs/kde/frameworks/kuserfeedback/default.nix   |  6 +-----
 pkgs/kde/frameworks/kwidgetsaddons/default.nix  |  6 +-----
 pkgs/kde/frameworks/kwindowsystem/default.nix   |  2 --
 pkgs/kde/frameworks/prison/default.nix          |  2 ++
 .../frameworks/qqc2-desktop-style/default.nix   |  2 --
 pkgs/kde/frameworks/solid/default.nix           |  2 --
 pkgs/kde/frameworks/sonnet/default.nix          |  6 +-----
 .../frameworks/syntax-highlighting/default.nix  |  6 +-----
 pkgs/kde/gear/akonadi/default.nix               |  2 --
 pkgs/kde/gear/analitza/default.nix              |  2 --
 pkgs/kde/gear/angelfish/default.nix             |  1 +
 pkgs/kde/gear/arianna/default.nix               |  7 +++++--
 pkgs/kde/gear/audiotube/default.nix             |  2 +-
 pkgs/kde/gear/blinken/default.nix               |  6 ++----
 pkgs/kde/gear/cantor/default.nix                |  3 ++-
 pkgs/kde/gear/elisa/default.nix                 |  6 ++----
 pkgs/kde/gear/falkon/default.nix                |  4 ++--
 pkgs/kde/gear/ghostwriter/default.nix           |  9 ++++++---
 pkgs/kde/gear/gwenview/default.nix              |  6 +++++-
 pkgs/kde/gear/itinerary/default.nix             |  4 +++-
 pkgs/kde/gear/kalzium/default.nix               |  3 ++-
 pkgs/kde/gear/kasts/default.nix                 |  7 +++++--
 pkgs/kde/gear/kcachegrind/default.nix           |  3 ---
 pkgs/kde/gear/kclock/default.nix                |  6 ++----
 pkgs/kde/gear/kdeconnect-kde/default.nix        |  8 ++++++--
 .../kde/gear/kdegraphics-mobipocket/default.nix |  3 +++
 pkgs/kde/gear/kdenlive/default.nix              |  2 +-
 pkgs/kde/gear/kdepim-runtime/default.nix        |  2 +-
 pkgs/kde/gear/kdev-php/default.nix              |  2 ++
 pkgs/kde/gear/kdev-python/default.nix           |  7 ++++++-
 pkgs/kde/gear/kdevelop/default.nix              |  7 +++----
 pkgs/kde/gear/kgraphviewer/default.nix          |  7 +++++--
 pkgs/kde/gear/khelpcenter/default.nix           | 17 +++++++++++------
 pkgs/kde/gear/kimagemapeditor/default.nix       |  2 +-
 pkgs/kde/gear/kirigami-gallery/default.nix      |  6 +-----
 pkgs/kde/gear/klettres/default.nix              |  7 +++----
 pkgs/kde/gear/kmime/default.nix                 |  2 --
 pkgs/kde/gear/kmousetool/default.nix            |  6 ++----
 pkgs/kde/gear/kmouth/default.nix                |  2 +-
 pkgs/kde/gear/koko/default.nix                  |  7 +++++--
 pkgs/kde/gear/konqueror/default.nix             |  6 ++++--
 pkgs/kde/gear/konquest/default.nix              |  7 +++----
 pkgs/kde/gear/konsole/default.nix               |  6 ++----
 pkgs/kde/gear/konversation/default.nix          |  6 +-----
 pkgs/kde/gear/krecorder/default.nix             |  2 +-
 pkgs/kde/gear/ksirk/default.nix                 |  2 +-
 pkgs/kde/gear/ktuberling/default.nix            |  3 ++-
 pkgs/kde/gear/kunifiedpush/default.nix          |  3 ++-
 pkgs/kde/gear/kwave/default.nix                 |  6 ++++--
 pkgs/kde/gear/kweather/default.nix              |  4 +++-
 pkgs/kde/gear/kweathercore/default.nix          |  2 +-
 pkgs/kde/gear/kwordquiz/default.nix             |  6 ++----
 pkgs/kde/gear/libkdepim/default.nix             |  7 +------
 pkgs/kde/gear/libksieve/default.nix             |  6 ++----
 pkgs/kde/gear/massif-visualizer/default.nix     |  7 ++++---
 pkgs/kde/gear/merkuro/default.nix               |  3 ++-
 pkgs/kde/gear/messagelib/default.nix            |  1 +
 pkgs/kde/gear/okular/default.nix                |  6 +++++-
 pkgs/kde/gear/parley/default.nix                |  6 ++++--
 pkgs/kde/gear/skanpage/default.nix              |  6 +++++-
 pkgs/kde/gear/step/default.nix                  |  2 --
 pkgs/kde/gear/tokodon/default.nix               |  7 +++++--
 pkgs/kde/misc/kdiagram/default.nix              |  6 +-----
 pkgs/kde/misc/kirigami-addons/default.nix       |  4 +---
 pkgs/kde/misc/phonon-vlc/default.nix            |  2 --
 pkgs/kde/misc/phonon/default.nix                |  6 +-----
 pkgs/kde/plasma/krdp/default.nix                | 12 +++++++-----
 pkgs/kde/plasma/kscreen/default.nix             |  2 +-
 pkgs/kde/plasma/kwin/default.nix                |  4 +++-
 pkgs/kde/plasma/layer-shell-qt/default.nix      |  6 ++++--
 pkgs/kde/plasma/libkscreen/default.nix          |  2 --
 pkgs/kde/plasma/plasma-dialer/default.nix       |  6 +++++-
 pkgs/kde/plasma/plasma-integration/default.nix  |  2 ++
 pkgs/kde/plasma/plasma-mobile/default.nix       |  9 +++++++--
 pkgs/kde/plasma/plasma-nm/default.nix           |  6 +++++-
 pkgs/kde/plasma/plasma-workspace/default.nix    |  4 +++-
 pkgs/kde/plasma/spectacle/default.nix           |  6 +++++-
 .../plasma/xdg-desktop-portal-kde/default.nix   |  6 +++++-
 97 files changed, 220 insertions(+), 253 deletions(-)

diff --git a/pkgs/kde/frameworks/extra-cmake-modules/default.nix b/pkgs/kde/frameworks/extra-cmake-modules/default.nix
index d0b5c09a101d..a7711db03ddf 100644
--- a/pkgs/kde/frameworks/extra-cmake-modules/default.nix
+++ b/pkgs/kde/frameworks/extra-cmake-modules/default.nix
@@ -1,16 +1,20 @@
 {
   mkKdeDerivation,
   python3,
+  qttools,
 }:
 mkKdeDerivation {
   pname = "extra-cmake-modules";
 
   outputs = [ "out" ];
 
-  # Packages that have an Android APK (e.g. KWeather) require Python3 at build time.
-  # See: https://invent.kde.org/frameworks/extra-cmake-modules/-/blob/v6.1.0/modules/ECMAddAndroidApk.cmake?ref_type=tags#L57
   propagatedNativeBuildInputs = [
+    # Packages that have an Android APK (e.g. KWeather) require Python3 at build time.
+    # See: https://invent.kde.org/frameworks/extra-cmake-modules/-/blob/v6.1.0/modules/ECMAddAndroidApk.cmake?ref_type=tags#L57
     python3
+
+    # Most packages require QDoc to generate docs, even if they're not installed
+    (qttools.override { withClang = true; })
   ];
 
   setupHook = ./ecm-hook.sh;
diff --git a/pkgs/kde/frameworks/karchive/default.nix b/pkgs/kde/frameworks/karchive/default.nix
index d9d15c9592a8..53aaa1dfa0b5 100644
--- a/pkgs/kde/frameworks/karchive/default.nix
+++ b/pkgs/kde/frameworks/karchive/default.nix
@@ -1,15 +1,11 @@
 {
   mkKdeDerivation,
-  qttools,
   pkg-config,
   xz,
 }:
 mkKdeDerivation {
   pname = "karchive";
 
-  extraNativeBuildInputs = [
-    qttools
-    pkg-config
-  ];
+  extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [ xz ];
 }
diff --git a/pkgs/kde/frameworks/kauth/default.nix b/pkgs/kde/frameworks/kauth/default.nix
index 4ed23d29fd1c..390bf1da4100 100644
--- a/pkgs/kde/frameworks/kauth/default.nix
+++ b/pkgs/kde/frameworks/kauth/default.nix
@@ -1,13 +1,8 @@
-{
-  mkKdeDerivation,
-  qttools,
-}:
+{ mkKdeDerivation }:
 mkKdeDerivation {
   pname = "kauth";
 
   # Late resolve paths so things end up in their own prefix
   # FIXME(later): discuss with upstream
   patches = [ ./fix-paths.patch ];
-
-  extraNativeBuildInputs = [ qttools ];
 }
diff --git a/pkgs/kde/frameworks/kbookmarks/default.nix b/pkgs/kde/frameworks/kbookmarks/default.nix
index e52786637ff1..2d93db76edf5 100644
--- a/pkgs/kde/frameworks/kbookmarks/default.nix
+++ b/pkgs/kde/frameworks/kbookmarks/default.nix
@@ -1,9 +1,4 @@
-{
-  mkKdeDerivation,
-  qttools,
-}:
+{ mkKdeDerivation }:
 mkKdeDerivation {
   pname = "kbookmarks";
-
-  extraNativeBuildInputs = [ qttools ];
 }
diff --git a/pkgs/kde/frameworks/kcodecs/default.nix b/pkgs/kde/frameworks/kcodecs/default.nix
index c2649fe03dec..66c0ae45cb0e 100644
--- a/pkgs/kde/frameworks/kcodecs/default.nix
+++ b/pkgs/kde/frameworks/kcodecs/default.nix
@@ -1,13 +1,11 @@
 {
   mkKdeDerivation,
-  qttools,
   gperf,
 }:
 mkKdeDerivation {
   pname = "kcodecs";
 
   extraNativeBuildInputs = [
-    qttools
     gperf
   ];
 }
diff --git a/pkgs/kde/frameworks/kcompletion/default.nix b/pkgs/kde/frameworks/kcompletion/default.nix
index 922182e9280b..c21ebcf00a37 100644
--- a/pkgs/kde/frameworks/kcompletion/default.nix
+++ b/pkgs/kde/frameworks/kcompletion/default.nix
@@ -1,9 +1,4 @@
-{
-  mkKdeDerivation,
-  qttools,
-}:
+{ mkKdeDerivation }:
 mkKdeDerivation {
   pname = "kcompletion";
-
-  extraNativeBuildInputs = [ qttools ];
 }
diff --git a/pkgs/kde/frameworks/kconfig/default.nix b/pkgs/kde/frameworks/kconfig/default.nix
index 451ec7db5d28..57844a4ef4f0 100644
--- a/pkgs/kde/frameworks/kconfig/default.nix
+++ b/pkgs/kde/frameworks/kconfig/default.nix
@@ -1,11 +1,9 @@
 {
   mkKdeDerivation,
-  qttools,
   qtdeclarative,
 }:
 mkKdeDerivation {
   pname = "kconfig";
 
-  extraNativeBuildInputs = [ qttools ];
   extraPropagatedBuildInputs = [ qtdeclarative ];
 }
diff --git a/pkgs/kde/frameworks/kcoreaddons/default.nix b/pkgs/kde/frameworks/kcoreaddons/default.nix
index 55189f9f544f..af56971b86f0 100644
--- a/pkgs/kde/frameworks/kcoreaddons/default.nix
+++ b/pkgs/kde/frameworks/kcoreaddons/default.nix
@@ -1,6 +1,5 @@
 {
   mkKdeDerivation,
-  qttools,
   shared-mime-info,
   qtdeclarative,
 }:
@@ -8,7 +7,6 @@ mkKdeDerivation {
   pname = "kcoreaddons";
 
   extraNativeBuildInputs = [
-    qttools
     shared-mime-info
   ];
   extraBuildInputs = [ qtdeclarative ];
diff --git a/pkgs/kde/frameworks/kdbusaddons/default.nix b/pkgs/kde/frameworks/kdbusaddons/default.nix
index c75df4132c0b..86412e584169 100644
--- a/pkgs/kde/frameworks/kdbusaddons/default.nix
+++ b/pkgs/kde/frameworks/kdbusaddons/default.nix
@@ -1,10 +1,5 @@
-{
-  mkKdeDerivation,
-  qttools,
-}:
+{ mkKdeDerivation }:
 mkKdeDerivation {
   pname = "kdbusaddons";
-
-  extraNativeBuildInputs = [ qttools ];
   meta.mainProgram = "kquitapp6";
 }
diff --git a/pkgs/kde/frameworks/kdnssd/default.nix b/pkgs/kde/frameworks/kdnssd/default.nix
index ce22856035e3..3f2d6cc5df49 100644
--- a/pkgs/kde/frameworks/kdnssd/default.nix
+++ b/pkgs/kde/frameworks/kdnssd/default.nix
@@ -1,11 +1,9 @@
 {
   mkKdeDerivation,
-  qttools,
   avahi,
 }:
 mkKdeDerivation {
   pname = "kdnssd";
 
-  extraNativeBuildInputs = [ qttools ];
   extraBuildInputs = [ avahi ];
 }
diff --git a/pkgs/kde/frameworks/kglobalaccel/default.nix b/pkgs/kde/frameworks/kglobalaccel/default.nix
index 10d40753ae30..d0d45184885c 100644
--- a/pkgs/kde/frameworks/kglobalaccel/default.nix
+++ b/pkgs/kde/frameworks/kglobalaccel/default.nix
@@ -1,9 +1,4 @@
-{
-  mkKdeDerivation,
-  qttools,
-}:
+{ mkKdeDerivation }:
 mkKdeDerivation {
   pname = "kglobalaccel";
-
-  extraNativeBuildInputs = [ qttools ];
 }
diff --git a/pkgs/kde/frameworks/kholidays/default.nix b/pkgs/kde/frameworks/kholidays/default.nix
index 966ca350c6fd..21284ae13d94 100644
--- a/pkgs/kde/frameworks/kholidays/default.nix
+++ b/pkgs/kde/frameworks/kholidays/default.nix
@@ -1,11 +1,9 @@
 {
   mkKdeDerivation,
-  qttools,
   qtdeclarative,
 }:
 mkKdeDerivation {
   pname = "kholidays";
 
-  extraNativeBuildInputs = [ qttools ];
   extraBuildInputs = [ qtdeclarative ];
 }
diff --git a/pkgs/kde/frameworks/kirigami/default.nix b/pkgs/kde/frameworks/kirigami/default.nix
index 83edf8c52654..261d9fce3dbf 100644
--- a/pkgs/kde/frameworks/kirigami/default.nix
+++ b/pkgs/kde/frameworks/kirigami/default.nix
@@ -2,7 +2,6 @@
   stdenv,
   mkKdeDerivation,
   qtsvg,
-  qttools,
   qtdeclarative,
   qt5compat,
   qqc2-desktop-style,
@@ -17,12 +16,9 @@ let
   unwrapped = mkKdeDerivation {
     pname = "kirigami";
 
-    extraNativeBuildInputs = [
-      qtsvg
-      qttools
-    ];
+    extraNativeBuildInputs = [ qtsvg ];
     extraBuildInputs = [ qtdeclarative ];
-    extraPropagatedBuildInputs = [ qt5compat ];
+    propagatedNativeBuildInputs = [ qt5compat ];
   };
 in
 stdenv.mkDerivation {
diff --git a/pkgs/kde/frameworks/kitemviews/default.nix b/pkgs/kde/frameworks/kitemviews/default.nix
index 487d63092c00..f1d42fec3715 100644
--- a/pkgs/kde/frameworks/kitemviews/default.nix
+++ b/pkgs/kde/frameworks/kitemviews/default.nix
@@ -1,9 +1,4 @@
-{
-  mkKdeDerivation,
-  qttools,
-}:
+{ mkKdeDerivation }:
 mkKdeDerivation {
   pname = "kitemviews";
-
-  extraNativeBuildInputs = [ qttools ];
 }
diff --git a/pkgs/kde/frameworks/kjobwidgets/default.nix b/pkgs/kde/frameworks/kjobwidgets/default.nix
index b8b494310f45..695aeb9b06df 100644
--- a/pkgs/kde/frameworks/kjobwidgets/default.nix
+++ b/pkgs/kde/frameworks/kjobwidgets/default.nix
@@ -1,9 +1,5 @@
-{
-  mkKdeDerivation,
-  qttools,
-}:
+{ mkKdeDerivation }:
 mkKdeDerivation {
   pname = "kjobwidgets";
 
-  extraNativeBuildInputs = [ qttools ];
 }
diff --git a/pkgs/kde/frameworks/knotifications/default.nix b/pkgs/kde/frameworks/knotifications/default.nix
index 08b8decea8f0..88f60f33abcd 100644
--- a/pkgs/kde/frameworks/knotifications/default.nix
+++ b/pkgs/kde/frameworks/knotifications/default.nix
@@ -1,13 +1,11 @@
 {
   mkKdeDerivation,
-  qttools,
   qtdeclarative,
   libcanberra,
 }:
 mkKdeDerivation {
   pname = "knotifications";
 
-  extraNativeBuildInputs = [ qttools ];
   extraBuildInputs = [
     qtdeclarative
     libcanberra
diff --git a/pkgs/kde/frameworks/kstatusnotifieritem/default.nix b/pkgs/kde/frameworks/kstatusnotifieritem/default.nix
index e6845ef56985..fcfc993a915d 100644
--- a/pkgs/kde/frameworks/kstatusnotifieritem/default.nix
+++ b/pkgs/kde/frameworks/kstatusnotifieritem/default.nix
@@ -1,9 +1,5 @@
-{
-  mkKdeDerivation,
-  qttools,
-}:
+{ mkKdeDerivation }:
 mkKdeDerivation {
   pname = "kstatusnotifieritem";
 
-  extraNativeBuildInputs = [ qttools ];
 }
diff --git a/pkgs/kde/frameworks/ktexteditor/default.nix b/pkgs/kde/frameworks/ktexteditor/default.nix
index e7c470c99d09..2aec466ec92e 100644
--- a/pkgs/kde/frameworks/ktexteditor/default.nix
+++ b/pkgs/kde/frameworks/ktexteditor/default.nix
@@ -7,6 +7,8 @@
 mkKdeDerivation {
   pname = "ktexteditor";
 
+  extraNativeBuildInputs = [ qtspeech ];
+
   extraBuildInputs = [
     qtdeclarative
     qtspeech
diff --git a/pkgs/kde/frameworks/ktextwidgets/default.nix b/pkgs/kde/frameworks/ktextwidgets/default.nix
index a90de215c598..f8a85ac10dba 100644
--- a/pkgs/kde/frameworks/ktextwidgets/default.nix
+++ b/pkgs/kde/frameworks/ktextwidgets/default.nix
@@ -1,13 +1,9 @@
 {
   mkKdeDerivation,
   qtspeech,
-  qttools,
 }:
 mkKdeDerivation {
   pname = "ktextwidgets";
 
-  extraBuildInputs = [
-    qtspeech
-    qttools
-  ];
+  extraNativeBuildInputs = [ qtspeech ];
 }
diff --git a/pkgs/kde/frameworks/kuserfeedback/default.nix b/pkgs/kde/frameworks/kuserfeedback/default.nix
index 7379061982b5..c441c1cc8b89 100644
--- a/pkgs/kde/frameworks/kuserfeedback/default.nix
+++ b/pkgs/kde/frameworks/kuserfeedback/default.nix
@@ -1,6 +1,5 @@
 {
   mkKdeDerivation,
-  qttools,
   qtsvg,
 }:
 mkKdeDerivation {
@@ -11,8 +10,5 @@ mkKdeDerivation {
     "-DENABLE_CONSOLE=0"
     "-DENABLE_CLI=0"
   ];
-  extraNativeBuildInputs = [
-    qttools
-    qtsvg
-  ];
+  extraNativeBuildInputs = [ qtsvg ];
 }
diff --git a/pkgs/kde/frameworks/kwidgetsaddons/default.nix b/pkgs/kde/frameworks/kwidgetsaddons/default.nix
index 00e9adca5b2f..b42ee90f69a4 100644
--- a/pkgs/kde/frameworks/kwidgetsaddons/default.nix
+++ b/pkgs/kde/frameworks/kwidgetsaddons/default.nix
@@ -1,9 +1,5 @@
-{
-  mkKdeDerivation,
-  qttools,
-}:
+{ mkKdeDerivation }:
 mkKdeDerivation {
   pname = "kwidgetsaddons";
 
-  extraNativeBuildInputs = [ qttools ];
 }
diff --git a/pkgs/kde/frameworks/kwindowsystem/default.nix b/pkgs/kde/frameworks/kwindowsystem/default.nix
index 5ae167b1cc9a..fb4349a53654 100644
--- a/pkgs/kde/frameworks/kwindowsystem/default.nix
+++ b/pkgs/kde/frameworks/kwindowsystem/default.nix
@@ -1,6 +1,5 @@
 {
   mkKdeDerivation,
-  qttools,
   qtdeclarative,
   qtwayland,
   pkg-config,
@@ -9,7 +8,6 @@ mkKdeDerivation {
   pname = "kwindowsystem";
 
   extraNativeBuildInputs = [
-    qttools
     pkg-config
   ];
   extraBuildInputs = [
diff --git a/pkgs/kde/frameworks/prison/default.nix b/pkgs/kde/frameworks/prison/default.nix
index 4cde20f930b0..61eb90e6990c 100644
--- a/pkgs/kde/frameworks/prison/default.nix
+++ b/pkgs/kde/frameworks/prison/default.nix
@@ -8,6 +8,8 @@
 mkKdeDerivation {
   pname = "prison";
 
+  propagatedNativeBuildInputs = [ qtmultimedia ];
+
   extraBuildInputs = [
     qtdeclarative
     qtmultimedia
diff --git a/pkgs/kde/frameworks/qqc2-desktop-style/default.nix b/pkgs/kde/frameworks/qqc2-desktop-style/default.nix
index 45f22d8fa5d3..469f4b23f1b9 100644
--- a/pkgs/kde/frameworks/qqc2-desktop-style/default.nix
+++ b/pkgs/kde/frameworks/qqc2-desktop-style/default.nix
@@ -1,13 +1,11 @@
 {
   mkKdeDerivation,
   qtdeclarative,
-  qttools,
   kirigami,
 }:
 mkKdeDerivation {
   pname = "qqc2-desktop-style";
 
-  extraNativeBuildInputs = [ qttools ];
   extraBuildInputs = [
     qtdeclarative
     kirigami.unwrapped
diff --git a/pkgs/kde/frameworks/solid/default.nix b/pkgs/kde/frameworks/solid/default.nix
index 6b767e9d43f7..51c4be689aeb 100644
--- a/pkgs/kde/frameworks/solid/default.nix
+++ b/pkgs/kde/frameworks/solid/default.nix
@@ -1,6 +1,5 @@
 {
   mkKdeDerivation,
-  qttools,
   bison,
   flex,
   libimobiledevice,
@@ -14,7 +13,6 @@ mkKdeDerivation {
   ];
 
   extraNativeBuildInputs = [
-    qttools
     bison
     flex
   ];
diff --git a/pkgs/kde/frameworks/sonnet/default.nix b/pkgs/kde/frameworks/sonnet/default.nix
index fbeb8b10d555..329f532a710c 100644
--- a/pkgs/kde/frameworks/sonnet/default.nix
+++ b/pkgs/kde/frameworks/sonnet/default.nix
@@ -1,7 +1,6 @@
 {
   mkKdeDerivation,
   qtdeclarative,
-  qttools,
   pkg-config,
   aspell,
   hunspell,
@@ -9,10 +8,7 @@
 mkKdeDerivation {
   pname = "sonnet";
 
-  extraNativeBuildInputs = [
-    qttools
-    pkg-config
-  ];
+  extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
     qtdeclarative
     aspell
diff --git a/pkgs/kde/frameworks/syntax-highlighting/default.nix b/pkgs/kde/frameworks/syntax-highlighting/default.nix
index 7985dcb95702..0b92eb7eccdc 100644
--- a/pkgs/kde/frameworks/syntax-highlighting/default.nix
+++ b/pkgs/kde/frameworks/syntax-highlighting/default.nix
@@ -1,16 +1,12 @@
 {
   mkKdeDerivation,
   qtdeclarative,
-  qttools,
   perl,
 }:
 mkKdeDerivation {
   pname = "syntax-highlighting";
 
   extraBuildInputs = [ qtdeclarative ];
-  extraNativeBuildInputs = [
-    qttools
-    perl
-  ];
+  extraNativeBuildInputs = [ perl ];
   meta.mainProgram = "ksyntaxhighlighter6";
 }
diff --git a/pkgs/kde/gear/akonadi/default.nix b/pkgs/kde/gear/akonadi/default.nix
index 6225b7e9cfda..843055db79d3 100644
--- a/pkgs/kde/gear/akonadi/default.nix
+++ b/pkgs/kde/gear/akonadi/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   mkKdeDerivation,
-  qttools,
   accounts-qt,
   kaccounts-integration,
   shared-mime-info,
@@ -36,7 +35,6 @@ mkKdeDerivation {
     ];
 
   extraNativeBuildInputs = [
-    qttools
     shared-mime-info
   ];
 
diff --git a/pkgs/kde/gear/analitza/default.nix b/pkgs/kde/gear/analitza/default.nix
index 4402ab1d5300..971c2f78f74d 100644
--- a/pkgs/kde/gear/analitza/default.nix
+++ b/pkgs/kde/gear/analitza/default.nix
@@ -2,7 +2,6 @@
   mkKdeDerivation,
   qt5compat,
   qtsvg,
-  qttools,
   qtdeclarative,
   eigen,
 }:
@@ -12,7 +11,6 @@ mkKdeDerivation {
   extraNativeBuildInputs = [
     qt5compat
     qtsvg
-    qttools
   ];
   extraBuildInputs = [
     qtdeclarative
diff --git a/pkgs/kde/gear/angelfish/default.nix b/pkgs/kde/gear/angelfish/default.nix
index 49c578b1c3d3..d18ca798d832 100644
--- a/pkgs/kde/gear/angelfish/default.nix
+++ b/pkgs/kde/gear/angelfish/default.nix
@@ -23,6 +23,7 @@ mkKdeDerivation rec {
     rustPlatform.cargoSetupHook
     cargo
     rustc
+    qtwebengine
   ];
 
   extraBuildInputs = [
diff --git a/pkgs/kde/gear/arianna/default.nix b/pkgs/kde/gear/arianna/default.nix
index 247da11b6d3d..ae4d5bf9d8b2 100644
--- a/pkgs/kde/gear/arianna/default.nix
+++ b/pkgs/kde/gear/arianna/default.nix
@@ -9,11 +9,14 @@
 mkKdeDerivation {
   pname = "arianna";
 
-  extraBuildInputs = [
+  extraNativeBuildInputs = [
     qthttpserver
-    qtsvg
     qtwebchannel
     qtwebengine
+  ];
+
+  extraBuildInputs = [
+    qtsvg
     kitemmodels
   ];
   meta.mainProgram = "arianna";
diff --git a/pkgs/kde/gear/audiotube/default.nix b/pkgs/kde/gear/audiotube/default.nix
index b27ab60155a5..6dc5d8ddc49b 100644
--- a/pkgs/kde/gear/audiotube/default.nix
+++ b/pkgs/kde/gear/audiotube/default.nix
@@ -27,11 +27,11 @@ mkKdeDerivation {
 
   extraNativeBuildInputs = [
     ps.pybind11
+    qtmultimedia
   ];
 
   extraBuildInputs = [
     qtdeclarative
-    qtmultimedia
     qtsvg
 
     extra-cmake-modules
diff --git a/pkgs/kde/gear/blinken/default.nix b/pkgs/kde/gear/blinken/default.nix
index 885384e3f71b..fb8a2762e78f 100644
--- a/pkgs/kde/gear/blinken/default.nix
+++ b/pkgs/kde/gear/blinken/default.nix
@@ -6,9 +6,7 @@
 mkKdeDerivation {
   pname = "blinken";
 
-  extraBuildInputs = [
-    qtmultimedia
-    qtsvg
-  ];
+  extraNativeBuildInputs = [ qtmultimedia ];
+  extraBuildInputs = [ qtsvg ];
   meta.mainProgram = "blinken";
 }
diff --git a/pkgs/kde/gear/cantor/default.nix b/pkgs/kde/gear/cantor/default.nix
index 6269359ae178..5c86b1eebe74 100644
--- a/pkgs/kde/gear/cantor/default.nix
+++ b/pkgs/kde/gear/cantor/default.nix
@@ -19,11 +19,12 @@ mkKdeDerivation {
   extraNativeBuildInputs = [
     pkg-config
     shared-mime-info
+    qtwebengine
   ];
+
   extraBuildInputs = [
     qtsvg
     qttools
-    qtwebengine
 
     libqalculate
     libspectre
diff --git a/pkgs/kde/gear/elisa/default.nix b/pkgs/kde/gear/elisa/default.nix
index ee280ae93198..1bf6ccc95a06 100644
--- a/pkgs/kde/gear/elisa/default.nix
+++ b/pkgs/kde/gear/elisa/default.nix
@@ -6,9 +6,7 @@
 mkKdeDerivation {
   pname = "elisa";
 
-  extraBuildInputs = [
-    qtmultimedia
-    libvlc
-  ];
+  extraNativeBuildInputs = [ qtmultimedia ];
+  extraBuildInputs = [ libvlc ];
   meta.mainProgram = "elisa";
 }
diff --git a/pkgs/kde/gear/falkon/default.nix b/pkgs/kde/gear/falkon/default.nix
index a4fad195a7b0..a2313ded4306 100644
--- a/pkgs/kde/gear/falkon/default.nix
+++ b/pkgs/kde/gear/falkon/default.nix
@@ -1,22 +1,22 @@
 {
   mkKdeDerivation,
   extra-cmake-modules,
+  qt5compat,
   qtwebchannel,
   qtwebengine,
-  qttools,
   python3Packages,
 }:
 mkKdeDerivation {
   pname = "falkon";
 
   extraNativeBuildInputs = [
-    qttools
     qtwebchannel
     qtwebengine
   ];
 
   extraBuildInputs = [
     extra-cmake-modules
+    qt5compat
     qtwebchannel
     qtwebengine
     python3Packages.pyside6
diff --git a/pkgs/kde/gear/ghostwriter/default.nix b/pkgs/kde/gear/ghostwriter/default.nix
index 1bcb0e004050..9bd50ae6e7a4 100644
--- a/pkgs/kde/gear/ghostwriter/default.nix
+++ b/pkgs/kde/gear/ghostwriter/default.nix
@@ -16,12 +16,15 @@
 mkKdeDerivation {
   pname = "ghostwriter";
 
-  extraNativeBuildInputs = [ pkg-config ];
+  extraNativeBuildInputs = [
+    pkg-config
+    qtwebchannel
+    qtwebengine
+  ];
+
   extraBuildInputs = [
     qtsvg
     qttools
-    qtwebchannel
-    qtwebengine
     qt5compat
     kdoctools
     hunspell
diff --git a/pkgs/kde/gear/gwenview/default.nix b/pkgs/kde/gear/gwenview/default.nix
index 71780b6bf9a7..f0b7542fb8ea 100644
--- a/pkgs/kde/gear/gwenview/default.nix
+++ b/pkgs/kde/gear/gwenview/default.nix
@@ -14,7 +14,11 @@
 mkKdeDerivation {
   pname = "gwenview";
 
-  extraNativeBuildInputs = [ pkg-config ];
+  extraNativeBuildInputs = [
+    pkg-config
+    qtwayland
+  ];
+
   extraBuildInputs = [
     qtsvg
     qtwayland
diff --git a/pkgs/kde/gear/itinerary/default.nix b/pkgs/kde/gear/itinerary/default.nix
index 0b2292a2ada3..5c22ded1f225 100644
--- a/pkgs/kde/gear/itinerary/default.nix
+++ b/pkgs/kde/gear/itinerary/default.nix
@@ -15,11 +15,13 @@ mkKdeDerivation {
   extraNativeBuildInputs = [
     pkg-config
     shared-mime-info
+    qtpositioning
   ];
+
   extraBuildInputs = [
     qtlocation
-    qtpositioning
     libical
   ];
+
   meta.mainProgram = "itinerary";
 }
diff --git a/pkgs/kde/gear/kalzium/default.nix b/pkgs/kde/gear/kalzium/default.nix
index 7cdcd1efec63..bda1a9cb3cd0 100644
--- a/pkgs/kde/gear/kalzium/default.nix
+++ b/pkgs/kde/gear/kalzium/default.nix
@@ -14,12 +14,13 @@ mkKdeDerivation {
   extraNativeBuildInputs = [
     pkg-config
     ocaml
+    qtscxml
   ];
+
   extraBuildInputs = [
     eigen
     openbabel
     qtsvg
-    qtscxml
   ];
   meta.mainProgram = "kalzium";
 }
diff --git a/pkgs/kde/gear/kasts/default.nix b/pkgs/kde/gear/kasts/default.nix
index f95ea1c80892..87ca447e3b71 100644
--- a/pkgs/kde/gear/kasts/default.nix
+++ b/pkgs/kde/gear/kasts/default.nix
@@ -9,10 +9,13 @@
 mkKdeDerivation {
   pname = "kasts";
 
-  extraNativeBuildInputs = [ pkg-config ];
+  extraNativeBuildInputs = [
+    pkg-config
+    qtmultimedia
+  ];
+
   extraBuildInputs = [
     qtsvg
-    qtmultimedia
     taglib
     libvlc
   ];
diff --git a/pkgs/kde/gear/kcachegrind/default.nix b/pkgs/kde/gear/kcachegrind/default.nix
index d657c059ca22..c161a0ec5b9c 100644
--- a/pkgs/kde/gear/kcachegrind/default.nix
+++ b/pkgs/kde/gear/kcachegrind/default.nix
@@ -1,14 +1,11 @@
 {
   lib,
   mkKdeDerivation,
-  qttools,
   graphviz,
 }:
 mkKdeDerivation {
   pname = "kcachegrind";
 
-  extraNativeBuildInputs = [ qttools ];
-
   qtWrapperArgs = [
     "--suffix PATH : ${lib.makeBinPath [ graphviz ]}"
   ];
diff --git a/pkgs/kde/gear/kclock/default.nix b/pkgs/kde/gear/kclock/default.nix
index 56ec55e885da..194ecffe10e0 100644
--- a/pkgs/kde/gear/kclock/default.nix
+++ b/pkgs/kde/gear/kclock/default.nix
@@ -6,8 +6,6 @@
 mkKdeDerivation {
   pname = "kclock";
 
-  extraBuildInputs = [
-    qtsvg
-    qtmultimedia
-  ];
+  extraNativeBuildInputs = [ qtmultimedia ];
+  extraBuildInputs = [ qtsvg ];
 }
diff --git a/pkgs/kde/gear/kdeconnect-kde/default.nix b/pkgs/kde/gear/kdeconnect-kde/default.nix
index d81c487e452f..db00102ad141 100644
--- a/pkgs/kde/gear/kdeconnect-kde/default.nix
+++ b/pkgs/kde/gear/kdeconnect-kde/default.nix
@@ -26,11 +26,15 @@ mkKdeDerivation {
     echo "${sshfs}" > $out/nix-support/depends
   '';
 
-  extraNativeBuildInputs = [ pkg-config ];
-  extraBuildInputs = [
+  extraNativeBuildInputs = [
+    pkg-config
     qtconnectivity
     qtmultimedia
     qtwayland
+  ];
+
+  extraBuildInputs = [
+    qtwayland
     wayland
     wayland-protocols
     libfakekey
diff --git a/pkgs/kde/gear/kdegraphics-mobipocket/default.nix b/pkgs/kde/gear/kdegraphics-mobipocket/default.nix
index 56596b0537f6..7f6b0dfebb00 100644
--- a/pkgs/kde/gear/kdegraphics-mobipocket/default.nix
+++ b/pkgs/kde/gear/kdegraphics-mobipocket/default.nix
@@ -5,5 +5,8 @@
 mkKdeDerivation {
   pname = "kdegraphics-mobipocket";
 
+  # FIXME: this should not be necessary, but cmake cross is weird
+  extraNativeBuildInputs = [ qt5compat ];
+
   extraBuildInputs = [ qt5compat ];
 }
diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
index eaddc66b65f2..1e78deffe5f2 100644
--- a/pkgs/kde/gear/kdenlive/default.nix
+++ b/pkgs/kde/gear/kdenlive/default.nix
@@ -32,12 +32,12 @@ mkKdeDerivation {
   extraNativeBuildInputs = [
     pkg-config
     shared-mime-info
+    qtnetworkauth
   ];
 
   extraBuildInputs = [
     qtsvg
     qtmultimedia
-    qtnetworkauth
 
     qqc2-desktop-style
 
diff --git a/pkgs/kde/gear/kdepim-runtime/default.nix b/pkgs/kde/gear/kdepim-runtime/default.nix
index e3cd581afcd5..1b2259479955 100644
--- a/pkgs/kde/gear/kdepim-runtime/default.nix
+++ b/pkgs/kde/gear/kdepim-runtime/default.nix
@@ -18,10 +18,10 @@ mkKdeDerivation {
     pkg-config
     shared-mime-info
     libxslt
+    qtnetworkauth
   ];
   # FIXME: libkolabxml
   extraBuildInputs = [
-    qtnetworkauth
     qtspeech
     qtwebengine
     cyrus_sasl
diff --git a/pkgs/kde/gear/kdev-php/default.nix b/pkgs/kde/gear/kdev-php/default.nix
index 285c51170c6b..69fcc13aa01b 100644
--- a/pkgs/kde/gear/kdev-php/default.nix
+++ b/pkgs/kde/gear/kdev-php/default.nix
@@ -1,9 +1,11 @@
 {
   mkKdeDerivation,
   kdevelop-pg-qt,
+  qt5compat,
 }:
 mkKdeDerivation {
   pname = "kdev-php";
 
   extraNativeBuildInputs = [ kdevelop-pg-qt ];
+  extraBuildInputs = [ qt5compat ];
 }
diff --git a/pkgs/kde/gear/kdev-python/default.nix b/pkgs/kde/gear/kdev-python/default.nix
index 23901bb4d78e..9c9b39a6e207 100644
--- a/pkgs/kde/gear/kdev-python/default.nix
+++ b/pkgs/kde/gear/kdev-python/default.nix
@@ -1,4 +1,9 @@
-{ mkKdeDerivation }:
+{
+  mkKdeDerivation,
+  qt5compat,
+}:
 mkKdeDerivation {
   pname = "kdev-python";
+
+  extraBuildInputs = [ qt5compat ];
 }
diff --git a/pkgs/kde/gear/kdevelop/default.nix b/pkgs/kde/gear/kdevelop/default.nix
index 5a2b02b41530..e4def55487c7 100644
--- a/pkgs/kde/gear/kdevelop/default.nix
+++ b/pkgs/kde/gear/kdevelop/default.nix
@@ -23,10 +23,6 @@ mkKdeDerivation {
     shared-mime-info
   ];
 
-  extraPropagatedBuildInputs = [
-    qtwebengine
-  ];
-
   extraBuildInputs = [
     qttools
     apr
@@ -38,6 +34,9 @@ mkKdeDerivation {
     subversion
   ];
 
+  propagatedNativeBuildInputs = [ qtwebengine ];
+  extraPropagatedBuildInputs = [ qtwebengine ];
+
   extraCmakeFlags = [
     "-DCLANG_BUILTIN_DIR=${lib.getLib libclang}/lib/clang/${lib.versions.major libclang.version}/include"
     "-DAPR_CONFIG_PATH=${apr.dev}/bin"
diff --git a/pkgs/kde/gear/kgraphviewer/default.nix b/pkgs/kde/gear/kgraphviewer/default.nix
index 560d4685921a..2e7c91638bad 100644
--- a/pkgs/kde/gear/kgraphviewer/default.nix
+++ b/pkgs/kde/gear/kgraphviewer/default.nix
@@ -9,9 +9,12 @@
 mkKdeDerivation {
   pname = "kgraphviewer";
 
-  extraNativeBuildInputs = [ pkg-config ];
-  extraBuildInputs = [
+  extraNativeBuildInputs = [
+    pkg-config
     qt5compat
+  ];
+
+  extraBuildInputs = [
     qtsvg
     boost
     graphviz
diff --git a/pkgs/kde/gear/khelpcenter/default.nix b/pkgs/kde/gear/khelpcenter/default.nix
index 795ec3b4aeb3..3e793af53970 100644
--- a/pkgs/kde/gear/khelpcenter/default.nix
+++ b/pkgs/kde/gear/khelpcenter/default.nix
@@ -10,16 +10,21 @@
 mkKdeDerivation {
   pname = "khelpcenter";
 
-  extraBuildInputs = [
-    qtwebengine
-    xapian
-    python3
-    kio-extras
-  ];
   patches = [
     (replaceVars ./use_nix_paths_for_mansearch_utilities.patch {
       inherit man-db;
     })
   ];
+
+  extraNativeBuildInputs = [
+    qtwebengine
+  ];
+
+  extraBuildInputs = [
+    xapian
+    python3
+    kio-extras
+  ];
+
   meta.mainProgram = "khelpcenter";
 }
diff --git a/pkgs/kde/gear/kimagemapeditor/default.nix b/pkgs/kde/gear/kimagemapeditor/default.nix
index 9341cf5ab4db..43194262d3a0 100644
--- a/pkgs/kde/gear/kimagemapeditor/default.nix
+++ b/pkgs/kde/gear/kimagemapeditor/default.nix
@@ -5,6 +5,6 @@
 mkKdeDerivation {
   pname = "kimagemapeditor";
 
-  extraBuildInputs = [ qtwebengine ];
+  extraNativeBuildInputs = [ qtwebengine ];
   meta.mainProgram = "kimagemapeditor";
 }
diff --git a/pkgs/kde/gear/kirigami-gallery/default.nix b/pkgs/kde/gear/kirigami-gallery/default.nix
index bb739046baca..f99fd3e1fca6 100644
--- a/pkgs/kde/gear/kirigami-gallery/default.nix
+++ b/pkgs/kde/gear/kirigami-gallery/default.nix
@@ -1,13 +1,9 @@
 {
   mkKdeDerivation,
   qtsvg,
-  qttools,
 }:
 mkKdeDerivation {
   pname = "kirigami-gallery";
 
-  extraNativeBuildInputs = [
-    qtsvg
-    qttools
-  ];
+  extraNativeBuildInputs = [ qtsvg ];
 }
diff --git a/pkgs/kde/gear/klettres/default.nix b/pkgs/kde/gear/klettres/default.nix
index 70dd2dbcec72..50e22df635b2 100644
--- a/pkgs/kde/gear/klettres/default.nix
+++ b/pkgs/kde/gear/klettres/default.nix
@@ -6,9 +6,8 @@
 mkKdeDerivation {
   pname = "klettres";
 
-  extraBuildInputs = [
-    qtmultimedia
-    qtsvg
-  ];
+  extraNativeBuildInputs = [ qtmultimedia ];
+  extraBuildInputs = [ qtsvg ];
+
   meta.mainProgram = "klettres";
 }
diff --git a/pkgs/kde/gear/kmime/default.nix b/pkgs/kde/gear/kmime/default.nix
index 300185643481..4f1fcbea3500 100644
--- a/pkgs/kde/gear/kmime/default.nix
+++ b/pkgs/kde/gear/kmime/default.nix
@@ -1,11 +1,9 @@
 {
   mkKdeDerivation,
-  qttools,
   ki18n,
 }:
 mkKdeDerivation {
   pname = "kmime";
 
-  extraNativeBuildInputs = [ qttools ];
   extraBuildInputs = [ ki18n ];
 }
diff --git a/pkgs/kde/gear/kmousetool/default.nix b/pkgs/kde/gear/kmousetool/default.nix
index 7eca9ab12c73..3734dc36802d 100644
--- a/pkgs/kde/gear/kmousetool/default.nix
+++ b/pkgs/kde/gear/kmousetool/default.nix
@@ -6,9 +6,7 @@
 mkKdeDerivation {
   pname = "kmousetool";
 
-  extraBuildInputs = [
-    qtmultimedia
-    xorg.libXt
-  ];
+  extraNativeBuildInputs = [ qtmultimedia ];
+  extraBuildInputs = [ xorg.libXt ];
   meta.mainProgram = "kmousetool";
 }
diff --git a/pkgs/kde/gear/kmouth/default.nix b/pkgs/kde/gear/kmouth/default.nix
index 098f8a5ec33f..2b7dfc9d784c 100644
--- a/pkgs/kde/gear/kmouth/default.nix
+++ b/pkgs/kde/gear/kmouth/default.nix
@@ -5,6 +5,6 @@
 mkKdeDerivation {
   pname = "kmouth";
 
-  extraBuildInputs = [ qtspeech ];
+  extraNativeBuildInputs = [ qtspeech ];
   meta.mainProgram = "kmouth";
 }
diff --git a/pkgs/kde/gear/koko/default.nix b/pkgs/kde/gear/koko/default.nix
index 613f2981fe52..030eb4f98f88 100644
--- a/pkgs/kde/gear/koko/default.nix
+++ b/pkgs/kde/gear/koko/default.nix
@@ -37,10 +37,13 @@ mkKdeDerivation {
     ./optional-runtime-dependencies.patch
   ];
 
-  extraNativeBuildInputs = [ pkg-config ];
+  extraNativeBuildInputs = [
+    pkg-config
+    qtpositioning
+  ];
+
   extraBuildInputs = [
     qtmultimedia
-    qtpositioning
     qtsvg
     exiv2
   ];
diff --git a/pkgs/kde/gear/konqueror/default.nix b/pkgs/kde/gear/konqueror/default.nix
index 5bd29359e979..e8d9f1963440 100644
--- a/pkgs/kde/gear/konqueror/default.nix
+++ b/pkgs/kde/gear/konqueror/default.nix
@@ -6,8 +6,10 @@
 mkKdeDerivation {
   pname = "konqueror";
 
-  extraNativeBuildInputs = [ hunspell ];
-  extraBuildInputs = [ qtwebengine ];
+  extraNativeBuildInputs = [
+    hunspell
+    qtwebengine
+  ];
 
   extraCmakeFlags = [
     "-DWebEngineDictConverter_EXECUTABLE=${qtwebengine}/libexec/qwebengine_convert_dict"
diff --git a/pkgs/kde/gear/konquest/default.nix b/pkgs/kde/gear/konquest/default.nix
index 3b7cfbf59e54..8c28fdb9cfad 100644
--- a/pkgs/kde/gear/konquest/default.nix
+++ b/pkgs/kde/gear/konquest/default.nix
@@ -6,9 +6,8 @@
 mkKdeDerivation {
   pname = "konquest";
 
-  extraBuildInputs = [
-    qtscxml
-    qtsvg
-  ];
+  extraNativeBuildInputs = [ qtscxml ];
+  extraBuildInputs = [ qtsvg ];
+
   meta.mainProgram = "konquest";
 }
diff --git a/pkgs/kde/gear/konsole/default.nix b/pkgs/kde/gear/konsole/default.nix
index 0e95e6a045a8..8590786c8251 100644
--- a/pkgs/kde/gear/konsole/default.nix
+++ b/pkgs/kde/gear/konsole/default.nix
@@ -6,10 +6,8 @@
 mkKdeDerivation {
   pname = "konsole";
 
-  extraBuildInputs = [
-    qt5compat
-    qtmultimedia
-  ];
+  extraNativeBuildInputs = [ qtmultimedia ];
+  extraBuildInputs = [ qt5compat ];
 
   meta.mainProgram = "konsole";
 }
diff --git a/pkgs/kde/gear/konversation/default.nix b/pkgs/kde/gear/konversation/default.nix
index b78bb62f62fc..e2e59d5d2303 100644
--- a/pkgs/kde/gear/konversation/default.nix
+++ b/pkgs/kde/gear/konversation/default.nix
@@ -1,6 +1,5 @@
 {
   mkKdeDerivation,
-  qttools,
   qtmultimedia,
   qt5compat,
 }:
@@ -8,10 +7,7 @@ mkKdeDerivation {
   pname = "konversation";
 
   extraBuildInputs = [ qt5compat ];
-  extraNativeBuildInputs = [
-    qtmultimedia
-    qttools
-  ];
+  extraNativeBuildInputs = [ qtmultimedia ];
 
   meta.mainProgram = "konversation";
 }
diff --git a/pkgs/kde/gear/krecorder/default.nix b/pkgs/kde/gear/krecorder/default.nix
index 04d9d4c05826..812dd76bab3a 100644
--- a/pkgs/kde/gear/krecorder/default.nix
+++ b/pkgs/kde/gear/krecorder/default.nix
@@ -5,6 +5,6 @@
 mkKdeDerivation {
   pname = "krecorder";
 
-  extraBuildInputs = [ qtmultimedia ];
+  extraNativeBuildInputs = [ qtmultimedia ];
   meta.mainProgram = "krecorder";
 }
diff --git a/pkgs/kde/gear/ksirk/default.nix b/pkgs/kde/gear/ksirk/default.nix
index 2123d3d54abf..3414a68c3134 100644
--- a/pkgs/kde/gear/ksirk/default.nix
+++ b/pkgs/kde/gear/ksirk/default.nix
@@ -5,5 +5,5 @@
 mkKdeDerivation {
   pname = "ksirk";
 
-  extraBuildInputs = [ qtmultimedia ];
+  extraNativeBuildInputs = [ qtmultimedia ];
 }
diff --git a/pkgs/kde/gear/ktuberling/default.nix b/pkgs/kde/gear/ktuberling/default.nix
index 278f7f823d3d..7b51938398dd 100644
--- a/pkgs/kde/gear/ktuberling/default.nix
+++ b/pkgs/kde/gear/ktuberling/default.nix
@@ -5,6 +5,7 @@
 mkKdeDerivation {
   pname = "ktuberling";
 
-  extraBuildInputs = [ qtmultimedia ];
+  extraNativeBuildInputs = [ qtmultimedia ];
+
   meta.mainProgram = "ktuberling";
 }
diff --git a/pkgs/kde/gear/kunifiedpush/default.nix b/pkgs/kde/gear/kunifiedpush/default.nix
index ccecbca0f2a3..bd336165013d 100644
--- a/pkgs/kde/gear/kunifiedpush/default.nix
+++ b/pkgs/kde/gear/kunifiedpush/default.nix
@@ -7,8 +7,9 @@
 mkKdeDerivation {
   pname = "kunifiedpush";
 
+  extraNativeBuildInputs = [ qtwebsockets ];
+
   extraBuildInputs = [
-    qtwebsockets
     kdeclarative
     kpackage
   ];
diff --git a/pkgs/kde/gear/kwave/default.nix b/pkgs/kde/gear/kwave/default.nix
index e7fbff9937ca..79e203ed5fde 100644
--- a/pkgs/kde/gear/kwave/default.nix
+++ b/pkgs/kde/gear/kwave/default.nix
@@ -19,10 +19,12 @@
 mkKdeDerivation {
   pname = "kwave";
 
-  extraNativeBuildInputs = [ pkg-config ];
-  extraBuildInputs = [
+  extraNativeBuildInputs = [
+    pkg-config
     qtmultimedia
+  ];
 
+  extraBuildInputs = [
     alsa-lib
     audiofile
     fftw
diff --git a/pkgs/kde/gear/kweather/default.nix b/pkgs/kde/gear/kweather/default.nix
index 20d4c8a1e670..fcf5c797aecc 100644
--- a/pkgs/kde/gear/kweather/default.nix
+++ b/pkgs/kde/gear/kweather/default.nix
@@ -7,10 +7,12 @@
 mkKdeDerivation {
   pname = "kweather";
 
+  extraNativeBuildInputs = [ qtcharts ];
+
   extraBuildInputs = [
     qtsvg
-    qtcharts
     kholidays
   ];
+
   meta.mainProgram = "kweather";
 }
diff --git a/pkgs/kde/gear/kweathercore/default.nix b/pkgs/kde/gear/kweathercore/default.nix
index ca45515dfdb8..eb3b30ec3707 100644
--- a/pkgs/kde/gear/kweathercore/default.nix
+++ b/pkgs/kde/gear/kweathercore/default.nix
@@ -5,5 +5,5 @@
 mkKdeDerivation {
   pname = "kweathercore";
 
-  extraBuildInputs = [ qtpositioning ];
+  extraNativeBuildInputs = [ qtpositioning ];
 }
diff --git a/pkgs/kde/gear/kwordquiz/default.nix b/pkgs/kde/gear/kwordquiz/default.nix
index ad57c8e2d71b..78ebeac177d1 100644
--- a/pkgs/kde/gear/kwordquiz/default.nix
+++ b/pkgs/kde/gear/kwordquiz/default.nix
@@ -6,9 +6,7 @@
 mkKdeDerivation {
   pname = "kwordquiz";
 
-  extraBuildInputs = [
-    qtsvg
-    qtmultimedia
-  ];
+  extraNativeBuildInputs = [ qtmultimedia ];
+  extraBuildInputs = [ qtsvg ];
   meta.mainProgram = "kwordquiz";
 }
diff --git a/pkgs/kde/gear/libkdepim/default.nix b/pkgs/kde/gear/libkdepim/default.nix
index fc9d3f3d637c..6c39a9db3ef5 100644
--- a/pkgs/kde/gear/libkdepim/default.nix
+++ b/pkgs/kde/gear/libkdepim/default.nix
@@ -1,9 +1,4 @@
-{
-  mkKdeDerivation,
-  qttools,
-}:
+{ mkKdeDerivation }:
 mkKdeDerivation {
   pname = "libkdepim";
-
-  extraNativeBuildInputs = [ qttools ];
 }
diff --git a/pkgs/kde/gear/libksieve/default.nix b/pkgs/kde/gear/libksieve/default.nix
index e36d8995687e..0c4db32bea1b 100644
--- a/pkgs/kde/gear/libksieve/default.nix
+++ b/pkgs/kde/gear/libksieve/default.nix
@@ -6,8 +6,6 @@
 mkKdeDerivation {
   pname = "libksieve";
 
-  extraBuildInputs = [
-    qtwebengine
-    cyrus_sasl
-  ];
+  extraNativeBuildInputs = [ qtwebengine ];
+  extraBuildInputs = [ cyrus_sasl ];
 }
diff --git a/pkgs/kde/gear/massif-visualizer/default.nix b/pkgs/kde/gear/massif-visualizer/default.nix
index 04b958217e74..51c286a6d3ad 100644
--- a/pkgs/kde/gear/massif-visualizer/default.nix
+++ b/pkgs/kde/gear/massif-visualizer/default.nix
@@ -7,9 +7,10 @@
 mkKdeDerivation {
   pname = "massif-visualizer";
 
-  extraBuildInputs = [
+  extraNativeBuildInputs = [
+    shared-mime-info
     qt5compat
-    qtsvg
   ];
-  extraNativeBuildInputs = [ shared-mime-info ];
+
+  extraBuildInputs = [ qtsvg ];
 }
diff --git a/pkgs/kde/gear/merkuro/default.nix b/pkgs/kde/gear/merkuro/default.nix
index a6a2c70c5732..94b1f99024f9 100644
--- a/pkgs/kde/gear/merkuro/default.nix
+++ b/pkgs/kde/gear/merkuro/default.nix
@@ -7,8 +7,9 @@
 mkKdeDerivation {
   pname = "merkuro";
 
+  extraNativeBuildInputs = [ qtlocation ];
+
   extraBuildInputs = [
-    qtlocation
     qtsvg
     libplasma
   ];
diff --git a/pkgs/kde/gear/messagelib/default.nix b/pkgs/kde/gear/messagelib/default.nix
index db8f4e04f045..e68c343ff1b7 100644
--- a/pkgs/kde/gear/messagelib/default.nix
+++ b/pkgs/kde/gear/messagelib/default.nix
@@ -5,5 +5,6 @@
 mkKdeDerivation {
   pname = "messagelib";
 
+  propagatedNativeBuildInputs = [ qtwebengine ];
   extraPropagatedBuildInputs = [ qtwebengine ];
 }
diff --git a/pkgs/kde/gear/okular/default.nix b/pkgs/kde/gear/okular/default.nix
index b6048d9611d4..d64404b4ed8f 100644
--- a/pkgs/kde/gear/okular/default.nix
+++ b/pkgs/kde/gear/okular/default.nix
@@ -14,7 +14,11 @@
 mkKdeDerivation {
   pname = "okular";
 
-  extraNativeBuildInputs = [ pkg-config ];
+  extraNativeBuildInputs = [
+    pkg-config
+    qtspeech
+  ];
+
   extraBuildInputs = [
     qtspeech
     qtsvg
diff --git a/pkgs/kde/gear/parley/default.nix b/pkgs/kde/gear/parley/default.nix
index e2a275c4c02c..d3f373847732 100644
--- a/pkgs/kde/gear/parley/default.nix
+++ b/pkgs/kde/gear/parley/default.nix
@@ -7,10 +7,12 @@
 mkKdeDerivation {
   pname = "parley";
 
-  extraBuildInputs = [
-    qtsvg
+  extraNativeBuildInputs = [
     qtmultimedia
     qtwebengine
   ];
+
+  extraBuildInputs = [ qtsvg ];
+
   meta.mainProgram = "parley";
 }
diff --git a/pkgs/kde/gear/skanpage/default.nix b/pkgs/kde/gear/skanpage/default.nix
index 4c9e10422098..276415cdd97c 100644
--- a/pkgs/kde/gear/skanpage/default.nix
+++ b/pkgs/kde/gear/skanpage/default.nix
@@ -8,10 +8,14 @@
 mkKdeDerivation {
   pname = "skanpage";
 
-  extraBuildInputs = [
+  extraNativeBuildInputs = [
     qtwebengine
+  ];
+
+  extraBuildInputs = [
     (tesseract5.override { enableLanguages = tesseractLanguages; })
     leptonica
   ];
+
   meta.mainProgram = "skanpage";
 }
diff --git a/pkgs/kde/gear/step/default.nix b/pkgs/kde/gear/step/default.nix
index 983755d21139..4c5283bde774 100644
--- a/pkgs/kde/gear/step/default.nix
+++ b/pkgs/kde/gear/step/default.nix
@@ -1,6 +1,5 @@
 {
   mkKdeDerivation,
-  qttools,
   qtsvg,
   pkg-config,
   eigen,
@@ -12,7 +11,6 @@ mkKdeDerivation {
   pname = "step";
 
   extraNativeBuildInputs = [
-    qttools
     qtsvg
     pkg-config
     shared-mime-info
diff --git a/pkgs/kde/gear/tokodon/default.nix b/pkgs/kde/gear/tokodon/default.nix
index 467ebc2837e6..410f909cfd2b 100644
--- a/pkgs/kde/gear/tokodon/default.nix
+++ b/pkgs/kde/gear/tokodon/default.nix
@@ -10,11 +10,14 @@
 mkKdeDerivation {
   pname = "tokodon";
 
-  extraNativeBuildInputs = [ pkg-config ];
+  extraNativeBuildInputs = [
+    pkg-config
+    qtwebsockets
+  ];
+
   extraBuildInputs = [
     qtmultimedia
     qtsvg
-    qtwebsockets
     qtwebview
     sonnet
   ];
diff --git a/pkgs/kde/misc/kdiagram/default.nix b/pkgs/kde/misc/kdiagram/default.nix
index 48355004b761..ac99319ca255 100644
--- a/pkgs/kde/misc/kdiagram/default.nix
+++ b/pkgs/kde/misc/kdiagram/default.nix
@@ -2,7 +2,6 @@
   lib,
   mkKdeDerivation,
   fetchurl,
-  qttools,
   qtsvg,
 }:
 mkKdeDerivation rec {
@@ -14,10 +13,7 @@ mkKdeDerivation rec {
     hash = "sha256-Rlmwws2dsYFD9avZyAYJHDqrarwalWu/goFas9MYnG0=";
   };
 
-  extraNativeBuildInputs = [
-    qttools
-    qtsvg
-  ];
+  extraNativeBuildInputs = [ qtsvg ];
 
   meta.license = [ lib.licenses.gpl2Only ];
 }
diff --git a/pkgs/kde/misc/kirigami-addons/default.nix b/pkgs/kde/misc/kirigami-addons/default.nix
index 96c5a4b7b204..458ea43c311b 100644
--- a/pkgs/kde/misc/kirigami-addons/default.nix
+++ b/pkgs/kde/misc/kirigami-addons/default.nix
@@ -4,7 +4,6 @@
   fetchurl,
   qtdeclarative,
   qt5compat,
-  qttools,
 }:
 mkKdeDerivation rec {
   pname = "kirigami-addons";
@@ -15,9 +14,8 @@ mkKdeDerivation rec {
     hash = "sha256-AAKK5N+Z4lBRg0XqKNnN9J1wDprKxIJzS7UThNoR+UU=";
   };
 
-  extraNativeBuildInputs = [ (qttools.override { withClang = true; }) ];
   extraBuildInputs = [ qtdeclarative ];
-  extraPropagatedBuildInputs = [ qt5compat ];
+  propagatedNativeBuildInputs = [ qt5compat ];
 
   meta.license = with lib.licenses; [
     bsd2
diff --git a/pkgs/kde/misc/phonon-vlc/default.nix b/pkgs/kde/misc/phonon-vlc/default.nix
index 88f278d92986..8823be7d9376 100644
--- a/pkgs/kde/misc/phonon-vlc/default.nix
+++ b/pkgs/kde/misc/phonon-vlc/default.nix
@@ -2,7 +2,6 @@
   lib,
   mkKdeDerivation,
   fetchurl,
-  qttools,
   libvlc,
 }:
 mkKdeDerivation rec {
@@ -14,7 +13,6 @@ mkKdeDerivation rec {
     hash = "sha256-M4R53EUeS5SzyltXje90Hc+C9cYmooB9NiNb4tznyaU=";
   };
 
-  extraNativeBuildInputs = [ qttools ];
   extraBuildInputs = [ libvlc ];
 
   cmakeFlags = [
diff --git a/pkgs/kde/misc/phonon/default.nix b/pkgs/kde/misc/phonon/default.nix
index 76e57f30b3a5..a9644f4c29d8 100644
--- a/pkgs/kde/misc/phonon/default.nix
+++ b/pkgs/kde/misc/phonon/default.nix
@@ -7,7 +7,6 @@
   pkg-config,
   libpulseaudio,
   qt5compat,
-  qttools,
 }:
 mkKdeDerivation rec {
   pname = "phonon";
@@ -25,10 +24,7 @@ mkKdeDerivation rec {
     qt5compat
   ];
 
-  extraNativeBuildInputs = [
-    pkg-config
-    qttools
-  ];
+  extraNativeBuildInputs = [ pkg-config ];
 
   cmakeFlags = [
     "-DPHONON_BUILD_QT5=0"
diff --git a/pkgs/kde/plasma/krdp/default.nix b/pkgs/kde/plasma/krdp/default.nix
index 2fa1c15f53fe..a78d306afc08 100644
--- a/pkgs/kde/plasma/krdp/default.nix
+++ b/pkgs/kde/plasma/krdp/default.nix
@@ -7,7 +7,7 @@
   qtwayland,
   freerdp,
   fetchpatch,
-  wayland,
+  wayland-scanner,
   wayland-protocols,
 }:
 mkKdeDerivation {
@@ -24,11 +24,13 @@ mkKdeDerivation {
     })
   ];
 
-  extraNativeBuildInputs = [ pkg-config ];
-  extraBuildInputs = [
+  extraNativeBuildInputs = [
+    pkg-config
     qtwayland
+  ];
+
+  extraBuildInputs = [
     freerdp
-    wayland
-    wayland-protocols
+    qtwayland
   ];
 }
diff --git a/pkgs/kde/plasma/kscreen/default.nix b/pkgs/kde/plasma/kscreen/default.nix
index 379e13d561c8..1acda6802a66 100644
--- a/pkgs/kde/plasma/kscreen/default.nix
+++ b/pkgs/kde/plasma/kscreen/default.nix
@@ -6,7 +6,7 @@
 mkKdeDerivation {
   pname = "kscreen";
 
-  extraBuildInputs = [ qtsensors ];
+  extraNativeBuildInputs = [ qtsensors ];
 
   postFixup = ''
     substituteInPlace $out/share/kglobalaccel/org.kde.kscreen.desktop \
diff --git a/pkgs/kde/plasma/kwin/default.nix b/pkgs/kde/plasma/kwin/default.nix
index 0d78ac721cf2..983870defeb7 100644
--- a/pkgs/kde/plasma/kwin/default.nix
+++ b/pkgs/kde/plasma/kwin/default.nix
@@ -44,10 +44,12 @@ mkKdeDerivation {
   extraNativeBuildInputs = [
     pkg-config
     python3
+    qtsensors
+    qtwayland
   ];
+
   extraBuildInputs = [
     qtquick3d
-    qtsensors
     qttools
     qtvirtualkeyboard
     qtwayland
diff --git a/pkgs/kde/plasma/layer-shell-qt/default.nix b/pkgs/kde/plasma/layer-shell-qt/default.nix
index 009b2633b6f7..4cd903c90790 100644
--- a/pkgs/kde/plasma/layer-shell-qt/default.nix
+++ b/pkgs/kde/plasma/layer-shell-qt/default.nix
@@ -6,6 +6,8 @@
 mkKdeDerivation {
   pname = "layer-shell-qt";
 
-  extraNativeBuildInputs = [ pkg-config ];
-  extraBuildInputs = [ qtwayland ];
+  extraNativeBuildInputs = [
+    pkg-config
+    qtwayland
+  ];
 }
diff --git a/pkgs/kde/plasma/libkscreen/default.nix b/pkgs/kde/plasma/libkscreen/default.nix
index fa969f46a537..dd00b0738975 100644
--- a/pkgs/kde/plasma/libkscreen/default.nix
+++ b/pkgs/kde/plasma/libkscreen/default.nix
@@ -1,7 +1,6 @@
 {
   mkKdeDerivation,
   qtwayland,
-  qttools,
   jq,
   wayland,
 }:
@@ -9,7 +8,6 @@ mkKdeDerivation {
   pname = "libkscreen";
 
   extraNativeBuildInputs = [
-    qttools
     qtwayland
     jq
     wayland
diff --git a/pkgs/kde/plasma/plasma-dialer/default.nix b/pkgs/kde/plasma/plasma-dialer/default.nix
index ca5a7cc22182..766b83c2590d 100644
--- a/pkgs/kde/plasma/plasma-dialer/default.nix
+++ b/pkgs/kde/plasma/plasma-dialer/default.nix
@@ -9,7 +9,11 @@
 mkKdeDerivation {
   pname = "plasma-dialer";
 
-  extraNativeBuildInputs = [ pkg-config ];
+  extraNativeBuildInputs = [
+    pkg-config
+    qtwayland
+  ];
+
   extraBuildInputs = [
     qtwayland
     callaudiod
diff --git a/pkgs/kde/plasma/plasma-integration/default.nix b/pkgs/kde/plasma/plasma-integration/default.nix
index 55c1bb7ee10a..e3831018b00f 100644
--- a/pkgs/kde/plasma/plasma-integration/default.nix
+++ b/pkgs/kde/plasma/plasma-integration/default.nix
@@ -61,6 +61,8 @@ mkKdeDerivation {
     "-DKF5XmlGui_DIR=${libsForQt5.kxmlgui.dev}/lib/cmake/KF5XmlGui"
   ];
 
+  extraNativeBuildInputs = [ qtwayland ];
+
   extraBuildInputs = [
     qtwayland
     xorg.libXcursor
diff --git a/pkgs/kde/plasma/plasma-mobile/default.nix b/pkgs/kde/plasma/plasma-mobile/default.nix
index 18de7ba8e59a..8fcbe7510831 100644
--- a/pkgs/kde/plasma/plasma-mobile/default.nix
+++ b/pkgs/kde/plasma/plasma-mobile/default.nix
@@ -8,11 +8,16 @@
 mkKdeDerivation {
   pname = "plasma-mobile";
 
-  extraNativeBuildInputs = [ pkg-config ];
-  extraBuildInputs = [
+  extraNativeBuildInputs = [
+    pkg-config
     qtsensors
     qtwayland
   ];
+
+  extraBuildInputs = [
+    qtwayland
+  ];
+
   postFixup = ''
     substituteInPlace "$out/share/wayland-sessions/plasma-mobile.desktop" \
       --replace-fail \
diff --git a/pkgs/kde/plasma/plasma-nm/default.nix b/pkgs/kde/plasma/plasma-nm/default.nix
index 3662452bad7b..de21dbed07b3 100644
--- a/pkgs/kde/plasma/plasma-nm/default.nix
+++ b/pkgs/kde/plasma/plasma-nm/default.nix
@@ -16,7 +16,11 @@ mkKdeDerivation {
     })
   ];
 
-  extraNativeBuildInputs = [ pkg-config ];
+  extraNativeBuildInputs = [
+    pkg-config
+    qtwebengine
+  ];
+
   extraBuildInputs = [
     qtwebengine
     mobile-broadband-provider-info
diff --git a/pkgs/kde/plasma/plasma-workspace/default.nix b/pkgs/kde/plasma/plasma-workspace/default.nix
index b5a8b5d3657f..b30d97344475 100644
--- a/pkgs/kde/plasma/plasma-workspace/default.nix
+++ b/pkgs/kde/plasma/plasma-workspace/default.nix
@@ -42,9 +42,11 @@ mkKdeDerivation {
   extraNativeBuildInputs = [
     pkg-config
     spirv-tools
+    qtpositioning
+    qtwayland
   ];
+
   extraBuildInputs = [
-    qtpositioning
     qtsvg
     qtwayland
 
diff --git a/pkgs/kde/plasma/spectacle/default.nix b/pkgs/kde/plasma/spectacle/default.nix
index c5c71a1beaa2..ddc64308fe93 100644
--- a/pkgs/kde/plasma/spectacle/default.nix
+++ b/pkgs/kde/plasma/spectacle/default.nix
@@ -7,9 +7,13 @@
 mkKdeDerivation {
   pname = "spectacle";
 
-  extraBuildInputs = [
+  extraNativeBuildInputs = [
     qtwayland
     qtmultimedia
+  ];
+
+  extraBuildInputs = [
+    qtwayland
     (opencv.override {
       enableCuda = false; # fails to compile, disabled in case someone sets config.cudaSupport
       enabledModules = [
diff --git a/pkgs/kde/plasma/xdg-desktop-portal-kde/default.nix b/pkgs/kde/plasma/xdg-desktop-portal-kde/default.nix
index 0614c0c191d5..cf6aaad08e53 100644
--- a/pkgs/kde/plasma/xdg-desktop-portal-kde/default.nix
+++ b/pkgs/kde/plasma/xdg-desktop-portal-kde/default.nix
@@ -7,7 +7,11 @@
 mkKdeDerivation {
   pname = "xdg-desktop-portal-kde";
 
-  extraNativeBuildInputs = [ pkg-config ];
+  extraNativeBuildInputs = [
+    pkg-config
+    qtwayland
+  ];
+
   extraBuildInputs = [
     qtwayland
     cups
