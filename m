From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtcreator: 13.0.2 -> 14.0.0
Date: Thu, 20 Jun 2024 09:01:00 +0000
Message-ID: <321209.patch.ec6a4c056053@nixpkgs.nixlore.dev>
In-Reply-To: <321209@nixpkgs.nixlore.dev>
References: <321209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321209/commits/ec6a4c056053649284b4c354d08d02f03ec70367
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to fetchFromGitHub, because upstream seems a bit slow to update
the tarballs in the download.qt.io link.
---
 pkgs/development/tools/qtcreator/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
index ef3d61e60f77..9f8b7c0f5f2b 100644
--- a/pkgs/development/tools/qtcreator/default.nix
+++ b/pkgs/development/tools/qtcreator/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , lib
-, fetchurl
+, fetchFromGitHub
 , cmake
 , pkg-config
 , ninja
@@ -30,11 +30,13 @@
 
 stdenv.mkDerivation rec {
   pname = "qtcreator";
-  version = "13.0.2";
+  version = "14.0.0";
 
-  src = fetchurl {
-    url = "https://download.qt.io/official_releases/${pname}/${lib.versions.majorMinor version}/${version}/qt-creator-opensource-src-${version}.tar.xz";
-    hash = "sha256-wSXMVSJhnH+PwoBadQq5bLu1al/fw4i2yxWrda9+wM4=";
+  src = fetchFromGitHub {
+    owner = "qt-creator";
+    repo = "qt-creator";
+    rev = "v${version}";
+    hash = "sha256-jGtRNEo3AVxNn1Ix4cywrtaw/xdCdCpCwfLHNbZstyY=";
   };
 
   nativeBuildInputs = [
