From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] linuxstopmotion: format with nixpkgs-rfc-style
Date: Fri, 01 Nov 2024 18:43:29 +0000
Message-ID: <352955.patch.f1023de6b679@nixpkgs.nixlore.dev>
In-Reply-To: <352955@nixpkgs.nixlore.dev>
References: <352955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352955/commits/f1023de6b67952356efbc662143523dfe08a7373
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/linuxstopmotion/default.nix         | 28 +++++++++++++++++--
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/linuxstopmotion/default.nix b/pkgs/applications/video/linuxstopmotion/default.nix
index bdf361cec9fc..a89b8d972965 100644
--- a/pkgs/applications/video/linuxstopmotion/default.nix
+++ b/pkgs/applications/video/linuxstopmotion/default.nix
@@ -1,4 +1,16 @@
-{ mkDerivation, lib, fetchgit, pkg-config, qmake, qtbase, qttools, qtmultimedia, libvorbis, libtar, libxml2 }:
+{
+  mkDerivation,
+  lib,
+  fetchgit,
+  pkg-config,
+  qmake,
+  qtbase,
+  qttools,
+  qtmultimedia,
+  libvorbis,
+  libtar,
+  libxml2,
+}:
 
 mkDerivation rec {
   version = "0.8.5";
@@ -10,8 +22,18 @@ mkDerivation rec {
     sha256 = "1612lkwsfzc59wvdj2zbj5cwsyw66bwn31jrzjrxvygxdh4ab069";
   };
 
-  nativeBuildInputs = [ qmake pkg-config ];
-  buildInputs = [ qtbase qttools qtmultimedia libvorbis libtar libxml2 ];
+  nativeBuildInputs = [
+    qmake
+    pkg-config
+  ];
+  buildInputs = [
+    qtbase
+    qttools
+    qtmultimedia
+    libvorbis
+    libtar
+    libxml2
+  ];
 
   postPatch = ''
     substituteInPlace stopmotion.pro --replace '$$[QT_INSTALL_BINS]' '${lib.getDev qttools}/bin'
