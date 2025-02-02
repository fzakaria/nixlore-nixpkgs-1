From: "lyranico" <lyranico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easyroam-connect-desktop: 1.3.5 -> 1.4.0
Date: Sun, 02 Feb 2025 15:38:46 +0000
Message-ID: <378854.patch.5544ca937eae@nixpkgs.nixlore.dev>
In-Reply-To: <378854@nixpkgs.nixlore.dev>
References: <378854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378854/commits/5544ca937eae4fdfbf2f642155134715f3d3dad8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ea/easyroam-connect-desktop/package.nix   | 24 +++++++++----------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ea/easyroam-connect-desktop/package.nix b/pkgs/by-name/ea/easyroam-connect-desktop/package.nix
index 3befba9a5211..b7fd491d8ca9 100644
--- a/pkgs/by-name/ea/easyroam-connect-desktop/package.nix
+++ b/pkgs/by-name/ea/easyroam-connect-desktop/package.nix
@@ -14,22 +14,26 @@
   webkitgtk_4_1,
   glib-networking,
   wrapGAppsHook3,
+  dpkg,
 }:
+
 stdenv.mkDerivation rec {
   pname = "easyroam-connect-desktop";
-  version = "1.3.5";
+  version = "1.4.0";
 
   src = fetchurl {
-    url = "http://packages.easyroam.de/repos/easyroam-desktop/pool/main/e/easyroam-desktop/easyroam_connect_desktop-${version}+${version}-linux.deb";
-    hash = "sha256-TRzEPPjsD1+eSuElvbTV4HJFfwfS+EH+r/OhdMP8KG0=";
+    url = "https://packages.easyroam.de/repos/easyroam-desktop/pool/main/e/easyroam-desktop/easyroam_connect_desktop-${version}+${version}-linux.deb";
+    hash = "sha256-pPiI/BzBgOrejuTIGaIHH0RcocICa/LYLSPrt+iwaR4=";
   };
 
   dontConfigure = true;
+
   dontBuild = true;
 
   nativeBuildInputs = [
     autoPatchelfHook
     wrapGAppsHook3
+    dpkg
   ];
 
   buildInputs = [
@@ -45,31 +49,25 @@ stdenv.mkDerivation rec {
     glib-networking
   ];
 
-  unpackPhase = ''
-    ar p $src data.tar.xz | tar xJ
-  '';
-
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out
-    cp -r usr/share $out/share
-
     mkdir -p $out/bin
+    cp -r usr/share $out/share
     ln -s $out/share/easyroam_connect_desktop/easyroam_connect_desktop $out/bin/easyroam_connect_desktop
 
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Manage and install your easyroam WiFi profiles";
     mainProgram = "easyroam_connect_desktop";
     longDescription = ''
       Using this software you can easily connect your device to eduroam® by simply logging in with your DFN-AAI account.
     '';
     homepage = "https://easyroam.de";
-    license = licenses.unfree;
-    maintainers = with maintainers; [
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
       shadows_withal
       MarchCraft
     ];
