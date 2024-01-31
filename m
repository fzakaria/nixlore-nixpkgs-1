From: "William Boulanger" <willbou2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] element-desktop-nightly: removed some trailing whitespaces
Date: Wed, 31 Jan 2024 04:23:05 +0000
Message-ID: <285179.patch.d36373d3d425@nixpkgs.nixlore.dev>
In-Reply-To: <285179@nixpkgs.nixlore.dev>
References: <285179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285179/commits/d36373d3d425b358433788b1321f8eba7f8543dd
X-GitHub-Login: willbou1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../element-desktop-nightly/default.nix                   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/element-desktop-nightly/default.nix b/pkgs/applications/networking/instant-messengers/element-desktop-nightly/default.nix
index b6b86d1ad894..9502183ed159 100644
--- a/pkgs/applications/networking/instant-messengers/element-desktop-nightly/default.nix
+++ b/pkgs/applications/networking/instant-messengers/element-desktop-nightly/default.nix
@@ -65,12 +65,12 @@ let
     src = if stdenv.hostPlatform.system == "x86_64-linux" then
         fetchurl {
             url = "https://packages.element.io/debian/pool/main/e/element-nightly/element-nightly_${version}_amd64.deb";
-           sha256 = "1biv7w4dn6ymin8mwwzkkq01lzjmzf2qjip4k84ng14hmd1ss3lj"; 
+            sha256 = "1biv7w4dn6ymin8mwwzkkq01lzjmzf2qjip4k84ng14hmd1ss3lj";
         }
     else if stdenv.hostPlatform.system == "aarch64-linux" then
         fetchurl {
             url = "https://packages.element.io/debian/pool/main/e/element-nightly/element-nightly_${version}_arm64.deb";
-           sha256 = "1lb331kqrya5hsss505wv0iy2a0h24n3nji491w56k6c6ymwzim6"; 
+            sha256 = "1lb331kqrya5hsss505wv0iy2a0h24n3nji491w56k6c6ymwzim6";
         }
     else
         throw "element-desktop-nightly is not supported on ${stdenv.hostPlatform.system}";
@@ -89,14 +89,14 @@ in stdenv.mkDerivation {
         glib
         xdg-utils
     ];
-    
+
     installPhase = ''
         mkdir -p $out
         dpkg -x $src $out
 
         cp -av $out/usr/* $out
         rm -rf $out/usr
-        
+
         mkdir -p $out/bin
         ln -s $out/opt/Element-Nightly/element-desktop-nightly $out/bin/element-desktop-nightly
     '';
