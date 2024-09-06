From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Fix qt5 error
Date: Fri, 06 Sep 2024 22:01:21 +0000
Message-ID: <340201.patch.3357725e09c5@nixpkgs.nixlore.dev>
In-Reply-To: <340201@nixpkgs.nixlore.dev>
References: <340201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340201/commits/3357725e09c5fcb2218387e6851331aea4eba22c
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/emilua-plugins/qt5/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/emilua-plugins/qt5/default.nix b/pkgs/development/emilua-plugins/qt5/default.nix
index 3b29378c0609..b01f4f78df60 100644
--- a/pkgs/development/emilua-plugins/qt5/default.nix
+++ b/pkgs/development/emilua-plugins/qt5/default.nix
@@ -10,7 +10,7 @@
   boost,
   luajit_openresty,
   asciidoctor,
-  qt5,
+  libsForQt5,
   emilua,
   liburing,
   fmt,
@@ -30,11 +30,11 @@ stdenv.mkDerivation rec {
   buildInputs = [
     luajit_openresty
     boost
-    qt5.qtdeclarative
+    libsForQt5.qtdeclarative
     emilua
     liburing
     fmt
-    qt5.qtbase
+    libsForQt5.qtbase
   ];
 
   nativeBuildInputs = [
@@ -44,8 +44,8 @@ stdenv.mkDerivation rec {
     asciidoctor
     meson
     ninja
-    qt5.wrapQtAppsHook
-    qt5.qttools
+    libsForQt5.wrapQtAppsHook
+    libsForQt5.qttools
   ];
 
   meta = with lib; {
