From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] net-news-wire: refactor into a FOD
Date: Wed, 20 Dec 2023 23:29:27 +0000
Message-ID: <275739.patch.0a2d35df01e0@nixpkgs.nixlore.dev>
In-Reply-To: <275739@nixpkgs.nixlore.dev>
References: <275739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275739/commits/0a2d35df01e092b099ce561e4c2b78bece807751
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids unpacking a new copy to the nixpkgs cache every time stdenvNoCC is touched
---
 pkgs/by-name/ne/net-news-wire/package.nix | 29 +++++++++--------------
 1 file changed, 11 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ne/net-news-wire/package.nix b/pkgs/by-name/ne/net-news-wire/package.nix
index 95873d5da0c6..ebe8d0d38637 100644
--- a/pkgs/by-name/ne/net-news-wire/package.nix
+++ b/pkgs/by-name/ne/net-news-wire/package.nix
@@ -1,29 +1,21 @@
 { lib
-, stdenvNoCC
-, fetchurl
-, unzip
+, fetchzip
 }:
 
-stdenvNoCC.mkDerivation rec {
+fetchzip rec {
   pname = "net-news-wire";
   version = "6.1.4";
 
-  src = fetchurl {
-    url = "https://github.com/Ranchero-Software/NetNewsWire/releases/download/mac-${version}/NetNewsWire${version}.zip";
-    hash = "sha256-dNdbniXGre8G2/Ac0GB3GHJ2k1dEiHmAlTX3dJOEC7s=";
-  };
-
-  sourceRoot = ".";
+  url = "https://github.com/Ranchero-Software/NetNewsWire/releases/download/mac-${version}/NetNewsWire${version}.zip";
+  hash = "sha256-GFSWlkC+IoKkfDifH4/TGuFeaJn+qH+xQCTwynFOntE=";
 
-  nativeBuildInputs = [
-    unzip
-  ];
+  stripRoot = false;
 
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/Applications
-    cp -R NetNewsWire.app $out/Applications/
-    runHook postInstall
+  postFetch = ''
+    rm -rf $out/__MACOSX
+    shopt -s extglob
+    mkdir $out/Applications
+    mv $out/!(Applications) $out/Applications
   '';
 
   meta = with lib; {
@@ -37,6 +29,7 @@ stdenvNoCC.mkDerivation rec {
       "https://github.com/Ranchero-Software/NetNewsWire/releases/tag/mac-${version}";
     license = licenses.mit;
     platforms = platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with maintainers; [ jakuzure ];
   };
 }
