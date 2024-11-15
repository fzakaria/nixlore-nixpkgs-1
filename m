From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mojave-gtk-theme: 2023-08-04 -> 2024-11-15
Date: Fri, 15 Nov 2024 20:24:00 +0000
Message-ID: <356273.patch.c7241a38a353@nixpkgs.nixlore.dev>
In-Reply-To: <356273@nixpkgs.nixlore.dev>
References: <356273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356273/commits/c7241a38a3534df9a2ebdc36bc34a03d74796eec
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mojave-gtk-theme/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mo/mojave-gtk-theme/package.nix b/pkgs/by-name/mo/mojave-gtk-theme/package.nix
index 2e302735f17c..dabb6e928dde 100644
--- a/pkgs/by-name/mo/mojave-gtk-theme/package.nix
+++ b/pkgs/by-name/mo/mojave-gtk-theme/package.nix
@@ -22,13 +22,13 @@
 let
 
   pname = "mojave-gtk-theme";
-  version = "2023-08-04";
+  version = "2024-11-15";
 
   main_src = fetchFromGitHub {
     owner = "vinceliuice";
     repo = pname;
     rev = version;
-    hash = "sha256-boS/GPjuJV5lZjyHW7tG74T6a3SASQVGnSz++5HkCuw=";
+    hash = "sha256-uL4lO6aWiDfOQkhpTnr/iVx1fI7n/fx7WYr5jDWPfYM=";
   };
 
   wallpapers_src = fetchFromGitHub {
@@ -97,13 +97,13 @@ stdenvNoCC.mkDerivation rec {
     do
       patchShebangs $f
       substituteInPlace $f \
-        --replace /usr/bin/inkscape ${inkscape}/bin/inkscape \
-        --replace /usr/bin/optipng ${optipng}/bin/optipng
+        --replace-fail /usr/bin/inkscape ${inkscape}/bin/inkscape \
+        --replace-fail /usr/bin/optipng ${optipng}/bin/optipng
     done
 
     ${lib.optionalString wallpapers ''
       for f in ../${wallpapers_src.name}/Mojave{,-timed}.xml; do
-        substituteInPlace $f --replace /usr $out
+        substituteInPlace $f --replace-fail /usr $out
       done
     ''}
   '';
@@ -120,6 +120,8 @@ stdenvNoCC.mkDerivation rec {
       --icon nixos \
       --dest $out/share/themes
 
+    rm $out/share/themes/*/COPYING
+
     ${lib.optionalString wallpapers ''
       mkdir -p $out/share/backgrounds/Mojave
       mkdir -p $out/share/gnome-background-properties
@@ -137,11 +139,11 @@ stdenvNoCC.mkDerivation rec {
 
   passthru.updateScript = gitUpdater { };
 
-  meta = with lib; {
+  meta = {
     description = "Mac OSX Mojave like theme for GTK based desktop environments";
     homepage = "https://github.com/vinceliuice/Mojave-gtk-theme";
-    license = licenses.gpl3Only;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.romildo ];
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.romildo ];
   };
 }
