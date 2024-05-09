From: "daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hmcl: update to 3.5.7 from 3.5.5
Date: Thu, 09 May 2024 18:40:23 +0000
Message-ID: <310403.patch.a79e24099e46@nixpkgs.nixlore.dev>
In-Reply-To: <310403@nixpkgs.nixlore.dev>
References: <310403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310403/commits/a79e24099e460868569e993b735c43961e19cf7e
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/hmcl/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/hmcl/default.nix b/pkgs/games/hmcl/default.nix
index 2dd9c7b7884e..f99dc58867bd 100644
--- a/pkgs/games/hmcl/default.nix
+++ b/pkgs/games/hmcl/default.nix
@@ -18,10 +18,10 @@
 }:
 
 let
-  version = "3.5.5";
+  version = "3.5.7";
   icon = fetchurl {
     url = "https://github.com/huanghongxun/HMCL/raw/release-${version}/HMCLauncher/HMCL/HMCL.ico";
-    hash = "sha256-MWp78rP4b39Scz5/gpsjwaJhSu+K9q3S2B2cD/V31MA=";
+    hash = "sha256-+EYL33VAzKHOMp9iXoJaSGZfv+ymDDYIx6i/1o47Dmc=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/huanghongxun/HMCL/releases/download/release-${version}/HMCL-${version}.jar";
-    hash = "sha256-bXZF38pd8I8cReuDNrZzDj1hp1Crk+P26JNiikUCg4g=";
+    hash = "sha256-ziqcauetWoFn58kBJ0KnqX5CPNC/Sn7DD/Buxdi977I=";
   };
 
   dontUnpack = true;
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
       mkdir -p $out/{bin,lib/hmcl}
       cp $src $out/lib/hmcl/hmcl.jar
       magick ${icon} hmcl.png
-      install -Dm644 hmcl.png $out/share/icons/hicolor/32x32/apps/hmcl.png
+      install -Dm644 hmcl-1.png $out/share/icons/hicolor/32x32/apps/hmcl.png
       makeBinaryWrapper ${jre}/bin/java $out/bin/hmcl \
         --add-flags "-jar $out/lib/hmcl/hmcl.jar" \
         --set LD_LIBRARY_PATH ${libpath}
