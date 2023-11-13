From: "eryngion" <eryngion@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/26] qt5.qtdeclarative: fix building with gcc15 and remove unused qtsvg dependency
Date: Mon, 13 Nov 2023 22:01:14 +0000
Message-ID: <267311.patch.a3868fe309ef@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311/commits/a3868fe309eff33646463eeecf8b04366ddb288c
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/5.15/default.nix     |  1 +
 .../libraries/qt-5/5.15/qtdeclarative-gcc15.patch    | 12 ++++++++++++
 .../libraries/qt-5/modules/qtdeclarative.nix         |  2 --
 3 files changed, 13 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/qt-5/5.15/qtdeclarative-gcc15.patch

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 2408c9607ab1..8f99acb94cbb 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -60,6 +60,7 @@ let
       ./qtdeclarative-default-disable-qmlcache.patch
       # add version specific QML import path
       ./qtdeclarative-qml-paths.patch
+      ./qtdeclarative-gcc15.patch
     ];
     qtlocation = lib.optionals stdenv.cc.isClang [
       # Fix build with Clang 16
diff --git a/pkgs/development/libraries/qt-5/5.15/qtdeclarative-gcc15.patch b/pkgs/development/libraries/qt-5/5.15/qtdeclarative-gcc15.patch
new file mode 100644
index 000000000000..87b70dc8d749
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.15/qtdeclarative-gcc15.patch
@@ -0,0 +1,12 @@
+diff --git a/src/qml/compiler/qv4compiler.cpp b/src/qml/compiler/qv4compiler.cpp
+index 18e19cf01c..13934eebb5 100644
+--- a/src/qml/compiler/qv4compiler.cpp
++++ b/src/qml/compiler/qv4compiler.cpp
+@@ -47,6 +47,7 @@
+ #include <private/qml_compile_hash_p.h>
+ #include <private/qqmlirbuilder_p.h>
+ #include <QCryptographicHash>
++#include <cstdint>
+ 
+ // Efficient implementation that takes advantage of powers of two.
+ static inline size_t roundUpToMultipleOf(size_t divisor, size_t x)
diff --git a/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix
index ad0465417dff..ad58f39837d7 100644
--- a/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix
@@ -2,14 +2,12 @@
   qtModule,
   python3,
   qtbase,
-  qtsvg,
 }:
 
 qtModule {
   pname = "qtdeclarative";
   propagatedBuildInputs = [
     qtbase
-    qtsvg
   ];
   nativeBuildInputs = [ python3 ];
   outputs = [
