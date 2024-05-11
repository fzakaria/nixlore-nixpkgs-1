From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tribler: 7.13.0 -> 7.14.0 remove duplicate libtorrent dependency add update script
Date: Sat, 11 May 2024 04:50:56 +0000
Message-ID: <310754.patch.15da9e1379ba@nixpkgs.nixlore.dev>
In-Reply-To: <310754@nixpkgs.nixlore.dev>
References: <310754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310754/commits/15da9e1379baa5f7ea144c0f0276a5f20491977c
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/tribler/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/p2p/tribler/default.nix b/pkgs/applications/networking/p2p/tribler/default.nix
index bb009ff0adf0..d7e4a7b81b50 100644
--- a/pkgs/applications/networking/p2p/tribler/default.nix
+++ b/pkgs/applications/networking/p2p/tribler/default.nix
@@ -6,6 +6,7 @@
 , makeWrapper
 , libtorrent-rasterbar-1_2_x
 , qt5
+, nix-update-script
 }:
 
 let
@@ -13,11 +14,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "tribler";
-  version = "7.13.0";
+  version = "7.14.0";
 
   src = fetchurl {
     url = "https://github.com/Tribler/tribler/releases/download/v${version}/Tribler-${version}.tar.xz";
-    hash = "sha256-j9+Kq6dOqiJCTY3vuRWGnciuwACU7L0pl73l6nkDLN4=";
+    hash = "sha256-fQJOs9P4y71De/+svmD7YZ4+tm/bC3rspm7SbOHlSR4=";
   };
 
   nativeBuildInputs = [
@@ -60,6 +61,7 @@ stdenv.mkDerivation rec {
     yappi
     yarl
     bitarray
+    filelock
     (pyipv8.overrideAttrs (p: rec {
       version = "2.10.0";
       src = fetchPypi {
@@ -68,7 +70,6 @@ stdenv.mkDerivation rec {
         hash = "sha256-yxiXBxBiPokequm+vjsHIoG9kQnRnbsOx3mYOd8nmiU=";
       };
     }))
-    libtorrent
     file-read-backwards
     brotli
     human-readable
@@ -106,6 +107,8 @@ stdenv.mkDerivation rec {
     export QT_PLUGIN_PATH="${qt5.qtsvg.bin}/${qt5.qtbase.qtPluginPrefix}"
   '';
 
+  passthru.updateScript = nix-update-script {};
+
   meta = with lib; {
     description = "Decentralised P2P filesharing client based on the Bittorrent protocol";
     mainProgram = "tribler";
