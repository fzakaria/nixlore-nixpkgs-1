From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nifskope: fix zlib build
Date: Sun, 26 Jan 2025 17:04:26 +0000
Message-ID: <377043.patch.e27810b82379@nixpkgs.nixlore.dev>
In-Reply-To: <377043@nixpkgs.nixlore.dev>
References: <377043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377043/commits/e27810b82379b2aea15ea436be123cd918169d54
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/nifskope/default.nix |  5 ++-
 pkgs/tools/graphics/nifskope/zlib.patch  | 39 ++++++++++++++++++++++++
 2 files changed, 43 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/graphics/nifskope/zlib.patch

diff --git a/pkgs/tools/graphics/nifskope/default.nix b/pkgs/tools/graphics/nifskope/default.nix
index 26e0d03540b9..c34ac5bdf935 100644
--- a/pkgs/tools/graphics/nifskope/default.nix
+++ b/pkgs/tools/graphics/nifskope/default.nix
@@ -7,6 +7,7 @@
   qttools,
   replaceVars,
   libGLU,
+  zlib,
   wrapQtAppsHook,
   fetchpatch,
 }:
@@ -19,12 +20,13 @@ stdenv.mkDerivation {
     owner = "niftools";
     repo = "nifskope";
     rev = "47b788d26ae0fa12e60e8e7a4f0fa945a510c7b2"; # `v${version}` doesn't work with submodules
-    sha256 = "1wqpn53rkq28ws3apqghkzyrib4wis91x171ns64g8kp4q6mfczi";
+    hash = "sha256-8TNXDSZ3okeMtuGEHpKOnKyY/Z/w4auG5kjgmUexF/M=";
     fetchSubmodules = true;
   };
 
   patches = [
     ./external-lib-paths.patch
+    ./zlib.patch
     (replaceVars ./qttools-bins.patch {
       qttools = "${qttools.dev}/bin";
     })
@@ -39,6 +41,7 @@ stdenv.mkDerivation {
     qtbase
     qttools
     libGLU
+    zlib
   ];
   nativeBuildInputs = [
     qmake
diff --git a/pkgs/tools/graphics/nifskope/zlib.patch b/pkgs/tools/graphics/nifskope/zlib.patch
new file mode 100644
index 000000000000..ff4c8ca31118
--- /dev/null
+++ b/pkgs/tools/graphics/nifskope/zlib.patch
@@ -0,0 +1,39 @@
+diff --git a/NifSkope.pro b/NifSkope.pro
+index 89b8471f6410..8e136ddf44c6 100644
+--- a/NifSkope.pro
++++ b/NifSkope.pro
+@@ -17,7 +17,7 @@ contains(QT_VERSION, ^5\\.[0-6]\\..*) {
+ CONFIG += c++14
+
+ # Dependencies
+-CONFIG += nvtristrip qhull zlib lz4 fsengine gli
++CONFIG += nvtristrip qhull lz4 fsengine gli
+
+ # Debug/Release options
+ CONFIG(debug, debug|release) {
+@@ -345,14 +345,6 @@ gli {
+     HEADERS += $$files($$PWD/lib/gli/external/glm/*.inl, true)
+ }
+
+-zlib {
+-    !*msvc*:QMAKE_CFLAGS += -isystem ./lib/zlib
+-    !*msvc*:QMAKE_CXXFLAGS += -isystem ./lib/zlib
+-    else:INCLUDEPATH += lib/zlib
+-    HEADERS += $$files($$PWD/lib/zlib/*.h, false)
+-    SOURCES += $$files($$PWD/lib/zlib/*.c, false)
+-}
+-
+ lz4 {
+     DEFINES += LZ4_STATIC XXH_PRIVATE_API
+
+@@ -442,6 +434,10 @@ win32 {
+     LIBS += -lopengl32 -lglu32
+ }
+
++unix {
++  LIBS += -lz
++}
++
+ unix:!macx {
+ 	LIBS += -lGLU
+ }
