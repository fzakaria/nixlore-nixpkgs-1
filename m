From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] guvcview: cleanup, use sfml_2
Date: Fri, 07 Mar 2025 00:25:17 +0000
Message-ID: <387764.patch.e0fdfb1054c5@nixpkgs.nixlore.dev>
In-Reply-To: <387764@nixpkgs.nixlore.dev>
References: <387764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387764/commits/e0fdfb1054c5016970c18349a49f05ff7f5b6943
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/guvcview/default.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/guvcview/default.nix b/pkgs/os-specific/linux/guvcview/default.nix
index af90c5d4f8d4..48282fee1183 100644
--- a/pkgs/os-specific/linux/guvcview/default.nix
+++ b/pkgs/os-specific/linux/guvcview/default.nix
@@ -14,7 +14,7 @@
   alsa-lib,
   gsl,
   libpng,
-  sfml,
+  sfml_2,
   pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
   libpulseaudio ? null,
   useQt ? false,
@@ -28,12 +28,12 @@
 
 assert pulseaudioSupport -> libpulseaudio != null;
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "2.1.0";
   pname = "guvcview";
 
   src = fetchurl {
-    url = "mirror://sourceforge/project/guvcview/source/guvcview-src-${version}.tar.bz2";
+    url = "mirror://sourceforge/project/guvcview/source/guvcview-src-${finalAttrs.version}.tar.bz2";
     hash = "sha256-PZPkyfq40aepveGm278E1s+dNHwTS1EotFhqHZC2PPs=";
   };
 
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
       udev
       gsl
       libpng
-      sfml
+      sfml_2
     ]
     ++ lib.optionals (pulseaudioSupport) [ libpulseaudio ]
     ++ lib.optionals (useGtk) [ gtk3 ]
@@ -70,12 +70,12 @@ stdenv.mkDerivation rec {
     ++ lib.optionals (useGtk) [ "--enable-gtk3" ]
     ++ lib.optionals (useQt) [ "--enable-qt5" ];
 
-  meta = with lib; {
+  meta = {
     description = "Simple interface for devices supported by the linux UVC driver";
     mainProgram = "guvcview";
     homepage = "https://guvcview.sourceforge.net";
-    maintainers = [ maintainers.coconnor ];
-    license = licenses.gpl3;
-    platforms = platforms.linux;
+    maintainers = [ lib.maintainers.coconnor ];
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
   };
-}
+})
