From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubuntu-themes: 20.10 -> 24.04
Date: Sun, 09 Mar 2025 11:55:49 +0000
Message-ID: <388418.patch.c3bcd9516179@nixpkgs.nixlore.dev>
In-Reply-To: <388418@nixpkgs.nixlore.dev>
References: <388418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388418/commits/c3bcd95161790fa39488d05d6ff68b288ae670e8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ub/ubuntu-themes/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ub/ubuntu-themes/package.nix b/pkgs/by-name/ub/ubuntu-themes/package.nix
index 2836b515b6af..c5ef88e309a3 100644
--- a/pkgs/by-name/ub/ubuntu-themes/package.nix
+++ b/pkgs/by-name/ub/ubuntu-themes/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "ubuntu-themes";
-  version = "20.10";
+  version = "24.04";
 
   src = fetchurl {
-    url = "https://launchpad.net/ubuntu/+archive/primary/+files/${pname}_${version}.orig.tar.gz";
-    sha256 = "00frn2dd4kjhlmwkasrx4a820fwrg8f8hmiwh51m63bpj00vwn0r";
+    url = "https://launchpad.net/ubuntu/+archive/primary/+sourcefiles/ubuntu-themes/${version}-0ubuntu1/ubuntu-themes_${version}.orig.tar.gz";
+    hash = "sha256-/SMwwDaSUe86SXNe7U9Sh7SzzlC4yOXVA+urAIxeDxk=";
   };
 
   nativeBuildInputs = [
@@ -51,13 +51,10 @@ stdenv.mkDerivation rec {
 
     mkdir -p $out/share/icons
     cp -a LoginIcons        $out/share/icons
-    cp -a suru-icons        $out/share/icons
     cp -a ubuntu-mobile     $out/share/icons
     cp -a ubuntu-mono-dark  $out/share/icons
     cp -a ubuntu-mono-light $out/share/icons
 
-    mv $out/share/icons/{suru-icons,suru}
-
     for theme in $out/share/icons/*; do
       gtk-update-icon-cache $theme
     done
@@ -70,14 +67,14 @@ stdenv.mkDerivation rec {
 
   dontCheckForBrokenSymlinks = true;
 
-  meta = with lib; {
+  meta = {
     description = "Ubuntu monochrome and Suru icon themes, Ambiance and Radiance themes, and Ubuntu artwork";
     homepage = "https://launchpad.net/ubuntu-themes";
-    license = with licenses; [
+    license = with lib.licenses; [
       cc-by-sa-40
       gpl3
     ];
-    platforms = platforms.linux;
-    maintainers = [ maintainers.romildo ];
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.romildo ];
   };
 }
