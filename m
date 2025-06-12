From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stopmotion: 0.8.7 -> 0.9.0
Date: Thu, 12 Jun 2025 15:15:45 +0000
Message-ID: <416171.patch.4cc07ec76f05@nixpkgs.nixlore.dev>
In-Reply-To: <416171@nixpkgs.nixlore.dev>
References: <416171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416171/commits/4cc07ec76f05b7134eb9f0808e6382706b476e59
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://invent.kde.org/multimedia/stopmotion/-/blob/master/CHANGELOG.md#090-2025-05-25

Fixes: https://github.com/NixOS/nixpkgs/issues/416134 ("Update Request: stopmotion 0.8.7 → 0.9.0")
---
 pkgs/by-name/st/stopmotion/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/st/stopmotion/package.nix b/pkgs/by-name/st/stopmotion/package.nix
index a285c847a6fb..4915d9aada97 100644
--- a/pkgs/by-name/st/stopmotion/package.nix
+++ b/pkgs/by-name/st/stopmotion/package.nix
@@ -4,31 +4,31 @@
   fetchgit,
   cmake,
   pkg-config,
-  qt5,
+  qt6,
   libvorbis,
   libarchive,
   libxml2,
 }:
 
 stdenv.mkDerivation rec {
-  version = "0.8.7";
+  version = "0.9.0";
   pname = "stopmotion";
 
   src = fetchgit {
     url = "https://invent.kde.org/multimedia/stopmotion";
     rev = version;
-    hash = "sha256-wqrB0mo7sI9ntWF9QlYmGiRiIoLkMzD+mQ6BzhbAKX8=";
+    hash = "sha256-RsFqvAmTJBVg32bnY2eA9jWWnuHgv66rZiWMqa6sviw=";
   };
 
   nativeBuildInputs = [
     cmake
     pkg-config
-    qt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
   buildInputs = [
-    qt5.qtbase
-    qt5.qttools
-    qt5.qtmultimedia
+    qt6.qtbase
+    qt6.qttools
+    qt6.qtmultimedia
     libvorbis
     libarchive
     libxml2
