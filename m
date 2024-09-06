From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Fix qt6
Date: Fri, 06 Sep 2024 22:01:22 +0000
Message-ID: <340201.patch.1880d2fe6ed4@nixpkgs.nixlore.dev>
In-Reply-To: <340201@nixpkgs.nixlore.dev>
References: <340201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340201/commits/1880d2fe6ed42de7577678d1756ab3e3092499f1
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/emilua-plugins/qt6/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/emilua-plugins/qt6/default.nix b/pkgs/development/emilua-plugins/qt6/default.nix
index 4d2924eb6fbf..3d88909bd3c4 100644
--- a/pkgs/development/emilua-plugins/qt6/default.nix
+++ b/pkgs/development/emilua-plugins/qt6/default.nix
@@ -7,12 +7,17 @@
   gperf,
   gawk,
   pkg-config,
+  cmake,
   boost,
   luajit_openresty,
   fmt,
   meson,
   emilua,
-  qt6,
+  qt,
+  qtdeclarative,
+  qtbase,
+  qttools,
+  wrapQtAppsHook,
   openssl,
   liburing,
 }:
@@ -35,8 +40,8 @@ stdenv.mkDerivation rec {
     fmt
     openssl
     liburing
-    qt6.qtdeclarative
-    qt6.qtbase
+    qtdeclarative
+    qtbase
   ];
 
   nativeBuildInputs = [
@@ -46,8 +51,8 @@ stdenv.mkDerivation rec {
     pkg-config
     meson
     ninja
-    qt6.wrapQtAppsHook
-    qt6.qttools
+    wrapQtAppsHook
+    qttools
   ];
 
   meta = with lib; {
