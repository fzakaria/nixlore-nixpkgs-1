From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fontforge: fix error: Core python package 'pkg_resources' not found: Cannot discover plugins
Date: Thu, 14 Nov 2024 01:19:48 +0000
Message-ID: <355789.patch.06fc75a3a442@nixpkgs.nixlore.dev>
In-Reply-To: <355789@nixpkgs.nixlore.dev>
References: <355789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355789/commits/06fc75a3a4424d3748521a3c12e156845f336745
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fontforge/default.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/fontforge/default.nix b/pkgs/tools/misc/fontforge/default.nix
index 045cabc09d0a..364bccfacbd8 100644
--- a/pkgs/tools/misc/fontforge/default.nix
+++ b/pkgs/tools/misc/fontforge/default.nix
@@ -29,10 +29,14 @@
   withExtras ? true,
   Carbon,
   Cocoa,
+  makeWrapper,
 }:
 
 assert withGTK -> withGUI;
 
+let
+  py = python.withPackages (ps: with ps; [ setuptools ]);
+in
 stdenv.mkDerivation rec {
   pname = "fontforge";
   version = "20230101";
@@ -70,6 +74,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     cmake
+    makeWrapper
   ];
   buildInputs =
     [
@@ -77,7 +82,7 @@ stdenv.mkDerivation rec {
       uthash
       woff2
       zeromq
-      python
+      py
       freetype
       zlib
       glib
@@ -111,16 +116,20 @@ stdenv.mkDerivation rec {
   '';
 
   postInstall =
-    # get rid of the runtime dependency on python
-    lib.optionalString (!withPython) ''
-      rm -r "$out/share/fontforge/python"
-    '';
+    ''
+      wrapProgram $out/bin/fontforge --suffix PYTHONPATH : "${py}/${py.sitePackages}"
+    ''
+    +
+      # get rid of the runtime dependency on python
+      lib.optionalString (!withPython) ''
+        rm -r "$out/share/fontforge/python"
+      '';
 
   meta = with lib; {
     description = "Font editor";
     homepage = "https://fontforge.github.io";
     platforms = platforms.all;
     license = licenses.bsd3;
-    maintainers = [ maintainers.erictapen ];
+    maintainers = with maintainers; [ erictapen ulysseszhan ];
   };
 }
