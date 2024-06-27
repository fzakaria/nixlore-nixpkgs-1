From: "iivusly" <iivusly@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk-mac-bundler: fix typo & use python2
Date: Thu, 27 Jun 2024 23:27:04 +0000
Message-ID: <323039.patch.01ba8ea79894@nixpkgs.nixlore.dev>
In-Reply-To: <323039@nixpkgs.nixlore.dev>
References: <323039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323039/commits/01ba8ea798944eeb02cb97296f6948ff0f00e3ac
X-GitHub-Login: iivusly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gtk-mac-bundler/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/gtk-mac-bundler/default.nix b/pkgs/development/tools/gtk-mac-bundler/default.nix
index a94534a9cb32..db6c808acb90 100644
--- a/pkgs/development/tools/gtk-mac-bundler/default.nix
+++ b/pkgs/development/tools/gtk-mac-bundler/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub }:
+{ stdenv, lib, python2, makeWrapper, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
   pname = "gtk-mac-bundler";
@@ -11,19 +11,26 @@ stdenv.mkDerivation rec {
     sha256 = "1kyyq2hc217i5vhbfff0ldgv0r3aziwryd1xlck5cw3s6hgskbza";
   };
 
+  buildInputs = [ python2 ];
+  nativeBuildInputs = [ makeWrapper ];
+
   installPhase = ''
     mkdir -p $out/bin
     substitute gtk-mac-bundler.in $out/bin/gtk-mac-bundler \
       --subst-var-by PATH $out/share
     chmod a+x $out/bin/gtk-mac-bundler
+    wrapProgram $out/bin/gtk-mac-bundler \
+      --set PATH ${lib.makeBinPath [
+        python2
+      ]}
 
     mkdir -p $out/share
     cp -r bundler $out/share
   '';
 
   meta = with lib; {
-    description = "Helper script that creates application bundles form GTK executables for macOS";
-    maintainers = [ maintainers.matthewbauer ];
+    description = "Helper script that creates application bundles from GTK executables for macOS";
+    maintainers = [ maintainers.matthewbauer maintainers.iivusly ];
     platforms = platforms.darwin;
     homepage = "https://gitlab.gnome.org/GNOME/gtk-mac-bundler";
     license = licenses.gpl2;
