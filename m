From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] stopmotion: 0.8.5 -> 0.8.7
Date: Fri, 01 Nov 2024 18:43:32 +0000
Message-ID: <352955.patch.a0559a164887@nixpkgs.nixlore.dev>
In-Reply-To: <352955@nixpkgs.nixlore.dev>
References: <352955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352955/commits/a0559a164887e512b428f301ce65b8252f73b64d
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream packaging changes:
* New upstream source URL
* qmake -> cmake
* libtar -> libarchive
---
 pkgs/by-name/st/stopmotion/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/st/stopmotion/package.nix b/pkgs/by-name/st/stopmotion/package.nix
index d3c9e67ce39d..a285c847a6fb 100644
--- a/pkgs/by-name/st/stopmotion/package.nix
+++ b/pkgs/by-name/st/stopmotion/package.nix
@@ -2,25 +2,26 @@
   lib,
   stdenv,
   fetchgit,
+  cmake,
   pkg-config,
   qt5,
   libvorbis,
-  libtar,
+  libarchive,
   libxml2,
 }:
 
 stdenv.mkDerivation rec {
-  version = "0.8.5";
+  version = "0.8.7";
   pname = "stopmotion";
 
   src = fetchgit {
-    url = "https://git.code.sf.net/p/linuxstopmotion/code";
+    url = "https://invent.kde.org/multimedia/stopmotion";
     rev = version;
-    sha256 = "1612lkwsfzc59wvdj2zbj5cwsyw66bwn31jrzjrxvygxdh4ab069";
+    hash = "sha256-wqrB0mo7sI9ntWF9QlYmGiRiIoLkMzD+mQ6BzhbAKX8=";
   };
 
   nativeBuildInputs = [
-    qt5.qmake
+    cmake
     pkg-config
     qt5.wrapQtAppsHook
   ];
@@ -29,14 +30,10 @@ stdenv.mkDerivation rec {
     qt5.qttools
     qt5.qtmultimedia
     libvorbis
-    libtar
+    libarchive
     libxml2
   ];
 
-  postPatch = ''
-    substituteInPlace stopmotion.pro --replace '$$[QT_INSTALL_BINS]' '${lib.getDev qt5.qttools}/bin'
-  '';
-
   meta = with lib; {
     description = "Create stop-motion animation movies";
     homepage = "http://linuxstopmotion.org/";
