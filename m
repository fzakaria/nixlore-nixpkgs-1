From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.polkit-qt: remove unused dependencies
Date: Sun, 27 Apr 2025 19:17:48 +0000
Message-ID: <402346.patch.3bfcf78cb785@nixpkgs.nixlore.dev>
In-Reply-To: <402346@nixpkgs.nixlore.dev>
References: <402346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402346/commits/3bfcf78cb785ef7255e49caa1c6c4c1112e9e0dc
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were added in 1d8ffebb1133f1ec3802562868b8b103f27eba93,
with little review or consideration, and no obvious reason.
The qt6 variant does not require these dependencies,
neither did the old qt4 or qt5 versions need them.
---
 .../libraries/polkit-qt-1/default.nix         | 28 ++++++-------------
 1 file changed, 8 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/libraries/polkit-qt-1/default.nix b/pkgs/development/libraries/polkit-qt-1/default.nix
index ff18b348a592..7d1d8a9d9e92 100644
--- a/pkgs/development/libraries/polkit-qt-1/default.nix
+++ b/pkgs/development/libraries/polkit-qt-1/default.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   lib,
   mkDerivation,
   fetchurl,
@@ -7,10 +6,6 @@
   pkg-config,
   polkit,
   glib,
-  pcre,
-  libselinux,
-  libsepol,
-  util-linux,
 }:
 
 mkDerivation rec {
@@ -18,7 +13,7 @@ mkDerivation rec {
   version = "0.114.0";
 
   src = fetchurl {
-    url = "mirror://kde/stable/${pname}/${pname}-${version}.tar.xz";
+    url = "mirror://kde/stable/polkit-qt-1/polkit-qt-1-${version}.tar.xz";
     sha256 = "sha256-LrDyJEWIgpX/or+8DDaThHoPlzu2sMPkzOAhi+fjkH4=";
   };
 
@@ -27,21 +22,14 @@ mkDerivation rec {
     pkg-config
   ];
 
-  buildInputs =
-    [
-      glib
-      pcre
-      polkit
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      libselinux
-      libsepol
-      util-linux
-    ];
+  buildInputs = [
+    glib
+    polkit
+  ];
 
-  meta = with lib; {
+  meta = {
     description = "Qt wrapper around PolKit";
-    maintainers = with maintainers; [ ttuegel ];
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ ttuegel ];
+    platforms = lib.platforms.linux;
   };
 }
