From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qbittorrent-enhanced: 4.6.7.10 -> 5.0.2.10
Date: Fri, 22 Nov 2024 09:56:47 +0000
Message-ID: <358112.patch.fece93b6d65c@nixpkgs.nixlore.dev>
In-Reply-To: <358112@nixpkgs.nixlore.dev>
References: <358112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358112/commits/fece93b6d65c3b96023f3089f17d341c3830f1c1
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbittorrent-enhanced/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/qb/qbittorrent-enhanced/package.nix b/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
index 7b73e1f660c9..ab78f36dae91 100644
--- a/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
+++ b/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
@@ -6,25 +6,25 @@
 , boost
 , libtorrent-rasterbar
 , openssl
-, qt5
+, qt6
 , zlib
 }:
 
 stdenv.mkDerivation rec {
   pname = "qbittorrent-enhanced";
-  version = "4.6.7.10";
+  version = "5.0.2.10";
 
   src = fetchFromGitHub {
     owner = "c0re100";
     repo = "qBittorrent-Enhanced-Edition";
     rev = "release-${version}";
-    hash = "sha256-Mr376nH2pE6NMF9IdDhZULwqkRr7472OZnKO86hb6ZI=";
+    hash = "sha256-9RCG530zWQ+qzP0Y+y69NFlBWVA8GT29dY8aC1cvq7o=";
   };
 
   nativeBuildInputs = [
     pkg-config
     cmake
-    qt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
@@ -32,8 +32,9 @@ stdenv.mkDerivation rec {
     boost
     zlib
     libtorrent-rasterbar
-    qt5.qtbase
-    qt5.qttools
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qttools
   ];
 
   meta = {
