From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] znc: sort html files to use reverse proxy correctly
Date: Sat, 20 Jan 2024 09:16:55 +0000
Message-ID: <282276.patch.4e40d7be8f9b@nixpkgs.nixlore.dev>
In-Reply-To: <282276@nixpkgs.nixlore.dev>
References: <282276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282276/commits/4e40d7be8f9b4726e9525f105f5b69369267924b
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/znc/default.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/znc/default.nix b/pkgs/applications/networking/znc/default.nix
index 667533871993..e30c765f1be3 100644
--- a/pkgs/applications/networking/znc/default.nix
+++ b/pkgs/applications/networking/znc/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, openssl, pkg-config
+{ lib, stdenv, fetchurl, openssl, pkg-config, brotli
 , withPerl ? false, perl
 , withPython ? false, python3
 , withTcl ? false, tcl
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     sha256 = "03fyi0j44zcanj1rsdx93hkdskwfvhbywjiwd17f9q1a7yp8l8zz";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [ pkg-config brotli ];
 
   buildInputs = [ openssl ]
     ++ lib.optional withPerl perl
@@ -39,6 +39,22 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  # Sort html files to use reverse proxy correctly and create static gzip and brotli files.
+  postInstall = ''
+    mkdir -p $out/share/znc/html/{skinfiles/_default_,modfiles/global/webadmin,pub}
+    ln -s $out/share/znc/webskins/_default_/pub/* -t $out/share/znc/html/pub
+    ln -s $out/share/znc/webskins/_default_/pub/{External.png,global.css} -t $out/share/znc/html/skinfiles/_default_
+    ln -s $out/share/znc/webskins/_default_/pub/robots.txt -t $out/share/znc/html
+    rm $out/share/znc/html/pub/{External.png,favicon.ico,global.css,robots.txt}
+    ln -s $out/share/znc/modules/webadmin/files/webadmin.{css,js} -t $out/share/znc/html/modfiles/global/webadmin
+    ln -s $out/share/znc/webskins/dark-clouds/pub/{dark-clouds.css,clouds-header.jpg} -t $out/share/znc/html/pub
+    ln -s $out/share/znc/webskins/forest/pub/{forest.css,forest-header.png} -t $out/share/znc/html/pub
+    ln -s $out/share/znc/webskins/ice/pub/{ice.css,pagebg.gif,linkbg.jpg} -t $out/share/znc/html/pub
+    find -L $out/share/znc/html -type f -regextype posix-extended -iregex '.*\.(css|js|txt)' \
+      -exec gzip --best --keep --force {} ';' \
+      -exec brotli --best --keep --no-copy-stat {} ';'
+  '';
+
   meta = with lib; {
     description = "Advanced IRC bouncer";
     homepage = "https://wiki.znc.in/ZNC";
