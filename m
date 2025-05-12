From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocenaudio: 3.13.8 -> 3.14.11
Date: Mon, 12 May 2025 22:34:21 +0000
Message-ID: <406601.patch.3af419812a8e@nixpkgs.nixlore.dev>
In-Reply-To: <406601@nixpkgs.nixlore.dev>
References: <406601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406601/commits/3af419812a8e588ea877cc2744f9ac0b429889fd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocenaudio/package.nix | 51 ++++++++++++++-------------
 1 file changed, 26 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/oc/ocenaudio/package.nix b/pkgs/by-name/oc/ocenaudio/package.nix
index a6f62dd127ed..d75dde3ab0ba 100644
--- a/pkgs/by-name/oc/ocenaudio/package.nix
+++ b/pkgs/by-name/oc/ocenaudio/package.nix
@@ -1,10 +1,10 @@
 {
-  stdenv,
   lib,
+  stdenv,
   fetchurl,
   autoPatchelfHook,
   dpkg,
-  qt5,
+  qt6,
   libjack2,
   alsa-lib,
   bzip2,
@@ -12,54 +12,55 @@
   xz,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocenaudio";
-  version = "3.13.8";
+  version = "3.14.11";
 
   src = fetchurl {
-    url = "https://www.ocenaudio.com/downloads/index.php/ocenaudio_debian9_64.deb?version=v${version}";
-    hash = "sha256-GKNho2xV6Lc4U5Ys4j+ZiGxE8irolcrTttN3PG1S2Ug=";
+    name = "ocenaudio.deb";
+    url = "https://www.ocenaudio.com/downloads/index.php/ocenaudio_debian12.deb?version=v${finalAttrs.version}";
+    hash = "sha256-+UQ4veSoqwNC6ENQVWmOFebiI6RQlV7rBL7n238xxyc=";
   };
 
   nativeBuildInputs = [
-    alsa-lib
     autoPatchelfHook
+    qt6.wrapQtAppsHook
+    dpkg
+  ];
+
+  buildInputs = [
+    xz
+    qt6.qtbase
     bzip2
     libjack2
+    alsa-lib
     libpulseaudio
-    qt5.qtbase
-    qt5.wrapQtAppsHook
-    xz
   ];
 
-  buildInputs = [ dpkg ];
-
-  dontUnpack = true;
   dontBuild = true;
   dontStrip = true;
 
   installPhase = ''
-    mkdir -p $out
-    dpkg -x $src $out
-    cp -av $out/opt/ocenaudio/* $out
-    rm -rf $out/opt
-    mv $out/usr/share $out/share
-    rm -rf $out/usr
+    runHook preInstall
+
+    cp -r opt/ocenaudio $out
+    cp -r usr/share $out/share
     substituteInPlace $out/share/applications/ocenaudio.desktop \
       --replace-fail "/opt/ocenaudio/bin/ocenaudio" "ocenaudio"
     mkdir -p $out/share/licenses/ocenaudio
     mv $out/bin/ocenaudio_license.txt $out/share/licenses/ocenaudio/LICENSE
-
     # Create symlink bzip2 library
     ln -s ${bzip2.out}/lib/libbz2.so.1 $out/lib/libbz2.so.1.0
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Cross-platform, easy to use, fast and functional audio editor";
     homepage = "https://www.ocenaudio.com";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ onny ];
+    maintainers = with lib.maintainers; [ onny ];
   };
-}
+})
