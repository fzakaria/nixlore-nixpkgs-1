From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Fix qt6 bot error /2
Date: Fri, 06 Sep 2024 22:01:24 +0000
Message-ID: <340201.patch.a08e6570ebf5@nixpkgs.nixlore.dev>
In-Reply-To: <340201@nixpkgs.nixlore.dev>
References: <340201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340201/commits/a08e6570ebf551e5546ea292b81b810f998b982e
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/emilua-plugins/qt6/default.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/emilua-plugins/qt6/default.nix b/pkgs/development/emilua-plugins/qt6/default.nix
index 1092be5d6a93..8b678247359e 100644
--- a/pkgs/development/emilua-plugins/qt6/default.nix
+++ b/pkgs/development/emilua-plugins/qt6/default.nix
@@ -13,10 +13,7 @@
   fmt,
   meson,
   emilua,
-  qtdeclarative,
-  qtbase,
-  qttools,
-  wrapQtAppsHook,
+  qt6Packages,
   openssl,
   liburing,
 }:
@@ -32,26 +29,26 @@ stdenv.mkDerivation rec {
     hash = "sha256-azMnM17HQMzC0ExgWurQzbR3fX9EwBRSu4kVTm3U2Ic=";
   };
 
-  buildInputs = [
+  buildInputs = with qt6Packages; [
+    qtbase
+    qtdeclarative
     boost
     luajit_openresty
     emilua
     fmt
     openssl
     liburing
-    qtdeclarative
-    qtbase
   ];
 
-  nativeBuildInputs = [
+  nativeBuildInputs = with qt6Packages; [
+    qttools
+    wrapQtAppsHook
     gperf
     gawk
     asciidoctor
     pkg-config
     meson
     ninja
-    wrapQtAppsHook
-    qttools
   ];
 
   meta = with lib; {
