From: "Dovydas Kersys" <dovydas@kersys.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] widevine-cdm: add aarch64 support
Date: Sun, 25 Aug 2024 14:56:51 +0000
Message-ID: <337261.patch.e332e2cfb9d5@nixpkgs.nixlore.dev>
In-Reply-To: <337261@nixpkgs.nixlore.dev>
References: <337261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337261/commits/e332e2cfb9d5a98c9872a8b2ef845f860f8977d1
X-GitHub-Login: dxwil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/misc/widevine-cdm.nix | 30 ++++++++-----------
 1 file changed, 13 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/networking/browsers/misc/widevine-cdm.nix b/pkgs/applications/networking/browsers/misc/widevine-cdm.nix
index e388c134260a..bd5813ddcccc 100644
--- a/pkgs/applications/networking/browsers/misc/widevine-cdm.nix
+++ b/pkgs/applications/networking/browsers/misc/widevine-cdm.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
-, fetchzip
 , fetchurl
+, fetchzip
 , fetchFromGitHub
 , squashfsTools
 , curl
@@ -13,20 +13,12 @@ stdenv.mkDerivation rec {
   version = "4.10.2710.0";
   lacrosVersion = "120.0.6098.0";
 
-  widevine-installer = if stdenv.isAarch64 then stdenv.mkDerivation rec {
-    name = "widevine-installer";
-    src = fetchFromGitHub {
+  widevineInstaller = if stdenv.isAarch64 then fetchFromGitHub {
       owner = "AsahiLinux";
-      repo = "${name}";
+      repo = "widevine-installer";
       rev = "7a3928fe1342fb07d96f61c2b094e3287588958b";
       sha256 = "sha256-XI1y4pVNpXS+jqFs0KyVMrxcULOJ5rADsgvwfLF6e0Y=";
-    };
-
-    installPhase = ''
-      mkdir -p "$out/bin/"
-      cp widevine_fixup.py "$out/bin/"
-    '';
-  } else null;
+    } else null;
 
   src = if stdenv.isAarch64 then fetchurl {
     url = "https://commondatastorage.googleapis.com/chromeos-localmirror/distfiles/chromeos-lacros-arm64-squash-zstd-${lacrosVersion}";
@@ -37,12 +29,12 @@ stdenv.mkDerivation rec {
     stripRoot = false;
   };
 
-  buildInputs = [ squashfsTools curl python3];
+  buildInputs = [ squashfsTools curl python3 ];
 
   unpackPhase = if stdenv.isAarch64 then ''
     curl -# -o lacros.squashfs "file://$src"
     unsquashfs -q lacros.squashfs 'WidevineCdm/*'
-    python3 ${widevine-installer}/bin/widevine_fixup.py squashfs-root/WidevineCdm/_platform_specific/cros_arm64/libwidevinecdm.so libwidevinecdm.so
+    python3 ${widevineInstaller}/widevine_fixup.py squashfs-root/WidevineCdm/_platform_specific/cros_arm64/libwidevinecdm.so libwidevinecdm.so
     cp squashfs-root/WidevineCdm/manifest.json .
     cp squashfs-root/WidevineCdm/LICENSE LICENSE.txt
   '' else null;
@@ -52,16 +44,20 @@ stdenv.mkDerivation rec {
 
     install -vD manifest.json $out/share/google/chrome/WidevineCdm/manifest.json
     install -vD LICENSE.txt $out/share/google/chrome/WidevineCdm/LICENSE.txt
-    install -vD libwidevinecdm.so $out/share/google/chrome/WidevineCdm/_platform_specific/linux_${ if stdenv.isAarch64 then "arm64" else "x64" }/libwidevinecdm.so
+    install -vD libwidevinecdm.so $out/share/google/chrome/WidevineCdm/_platform_specific/linux_${
+    if stdenv.targetPlatform.isAarch64 then "arm64"
+    else if stdenv.targetPlatform.isx86_64 then "x64"
+    else throw "Unsupported platform ${stdenv.targetPlatform.config}"
+    }/libwidevinecdm.so
 
     runHook postInstall
   '';
 
 # Accoring to widevine-installer: "Hack because Chromium hardcodes a check for this right now..."
-  postInstall = if stdenv.isAarch64 then ''
+  postInstall = lib.optionalString stdenv.isAarch64 ''
     mkdir -p "$out/share/google/chrome/WidevineCdm/_platform_specific/linux_x64"
     touch "$out/share/google/chrome/WidevineCdm/_platform_specific/linux_x64/libwidevinecdm.so"
-  '' else null;
+  '';
 
   meta = with lib; {
     description = "Widevine CDM";
