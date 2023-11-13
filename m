From: "eryngion" <eryngion@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/26] qt5.qtbase: fix mysql support for cross builds
Date: Mon, 13 Nov 2023 22:01:12 +0000
Message-ID: <267311.patch.3bfdd7d08f77@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311/commits/3bfdd7d08f77a624cf3dc57327280a9bb838d6df
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/5.15/default.nix   | 4 ++++
 pkgs/development/libraries/qt-5/modules/qtbase.nix | 7 +++----
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 2e4d3c1b1997..2408c9607ab1 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -49,6 +49,10 @@ let
         url = "https://gitlab.alpinelinux.org/alpine/aports/-/raw/81b14ae4eed038662b53cd20786fd5e0816279ec/community/qt5-qtbase/loongarch64.patch";
         hash = "sha256-BnpejF6/L73kVVts0R0/OMbVN8G4DXVFwBMJPLU9QbE=";
       })
+      (fetchpatch {
+        url = "https://salsa.debian.org/qt-kde-team/qt/qtbase/-/raw/6910758e1141f8ea65a8f2359ac30163d65bf6e2/debian/patches/cross_build_mysql.diff";
+        hash = "sha256-tzmmLmMXmeDwRVjdpWekDJvSkrIIlslC12HP7XPcm3E=";
+      })
     ];
     qtdeclarative = [
       ./qtdeclarative.patch
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index d7ac655b6eb9..5d0ce6206a05 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -63,8 +63,7 @@
   # options
   libGLSupported ? !stdenv.hostPlatform.isDarwin,
   libGL,
-  # qmake detection for libmysqlclient does not seem to work when cross compiling
-  mysqlSupport ? stdenv.hostPlatform == stdenv.buildPlatform,
+  mysqlSupport ? true,
   libmysqlclient,
   buildExamples ? false,
   buildTests ? false,
@@ -487,9 +486,9 @@ stdenv.mkDerivation (
           ]
           ++ lib.optionals mysqlSupport [
             "-L"
-            "${libmysqlclient}/lib"
+            "${libmysqlclient}/lib/mysql"
             "-I"
-            "${libmysqlclient}/include"
+            "${libmysqlclient}/include/mysql"
           ]
           ++ lib.optional (qttranslations != null) [
             "-translationdir"
