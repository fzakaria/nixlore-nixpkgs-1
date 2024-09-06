From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] fix formmating
Date: Fri, 06 Sep 2024 22:01:20 +0000
Message-ID: <340201.patch.74d0fc302213@nixpkgs.nixlore.dev>
In-Reply-To: <340201@nixpkgs.nixlore.dev>
References: <340201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340201/commits/74d0fc302213d0c058fb355f068ecc84eb72d2bd
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emilua-plugins/qt5/default.nix            | 32 ++++++++++++++++---
 .../emilua-plugins/qt6/default.nix            | 21 ++++++++++--
 2 files changed, 45 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/emilua-plugins/qt5/default.nix b/pkgs/development/emilua-plugins/qt5/default.nix
index 46911fc8bd13..3b29378c0609 100644
--- a/pkgs/development/emilua-plugins/qt5/default.nix
+++ b/pkgs/development/emilua-plugins/qt5/default.nix
@@ -1,5 +1,20 @@
-{ lib, stdenv, meson, ninja, fetchFromGitLab, gperf, gawk, pkg-config, boost
-, luajit_openresty, asciidoctor, qt5, emilua, liburing, fmt }:
+{
+  lib,
+  stdenv,
+  meson,
+  ninja,
+  fetchFromGitLab,
+  gperf,
+  gawk,
+  pkg-config,
+  boost,
+  luajit_openresty,
+  asciidoctor,
+  qt5,
+  emilua,
+  liburing,
+  fmt,
+}:
 
 stdenv.mkDerivation rec {
   pname = "emilua-qt5";
@@ -12,8 +27,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-FkBfzGzUX7dvHjWRBjVwppU4jZBbY02gP+fIta8mjIw=";
   };
 
-  buildInputs =
-    [ luajit_openresty boost qt5.qtdeclarative emilua liburing fmt qt5.qtbase ];
+  buildInputs = [
+    luajit_openresty
+    boost
+    qt5.qtdeclarative
+    emilua
+    liburing
+    fmt
+    qt5.qtbase
+  ];
 
   nativeBuildInputs = [
     gperf
@@ -33,4 +55,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ manipuladordedados ];
     platforms = platforms.linux;
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/emilua-plugins/qt6/default.nix b/pkgs/development/emilua-plugins/qt6/default.nix
index 76d2184ca9c4..4d2924eb6fbf 100644
--- a/pkgs/development/emilua-plugins/qt6/default.nix
+++ b/pkgs/development/emilua-plugins/qt6/default.nix
@@ -1,5 +1,21 @@
-{ lib, stdenv, fetchFromGitLab, asciidoctor, ninja, gperf, gawk, pkg-config
-, cmake, boost, luajit_openresty, fmt, meson, emilua, qt6, openssl, liburing }:
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  asciidoctor,
+  ninja,
+  gperf,
+  gawk,
+  pkg-config,
+  boost,
+  luajit_openresty,
+  fmt,
+  meson,
+  emilua,
+  qt6,
+  openssl,
+  liburing,
+}:
 
 stdenv.mkDerivation rec {
   pname = "emilua-qt6";
@@ -28,7 +44,6 @@ stdenv.mkDerivation rec {
     gawk
     asciidoctor
     pkg-config
-    cmake
     meson
     ninja
     qt6.wrapQtAppsHook
