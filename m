From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] eudic: refactor
Date: Thu, 10 Jul 2025 16:47:45 +0000
Message-ID: <424100.patch.7b42cc31402a@nixpkgs.nixlore.dev>
In-Reply-To: <424100@nixpkgs.nixlore.dev>
References: <424100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424100/commits/7b42cc31402aac7cf97cd548bcfb34cc10a3d2e6
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eu/eudic/package.nix | 27 ++++++++++++---------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/eu/eudic/package.nix b/pkgs/by-name/eu/eudic/package.nix
index 6ec07789dcb4..7b7d59ad703b 100644
--- a/pkgs/by-name/eu/eudic/package.nix
+++ b/pkgs/by-name/eu/eudic/package.nix
@@ -1,9 +1,11 @@
 {
-  fetchurl,
+  lib,
   stdenv,
+  fetchurl,
   autoPatchelfHook,
+  desktop-file-utils,
+  dpkg,
   makeWrapper,
-  lib,
   libnotify,
   libX11,
   libXScrnSaver,
@@ -29,12 +31,15 @@ stdenv.mkDerivation (finalAttrs: {
   version = "13.5.2";
 
   src = fetchurl {
+    name = "eudic.deb";
     url = "https://www.eudic.net/download/eudic.deb?v=${finalAttrs.version}";
     hash = "sha256-UPkDRaqWF/oydH6AMo3t3PUT5VU961EPLcFb5XwOXVs=";
   };
 
   nativeBuildInputs = [
     autoPatchelfHook
+    desktop-file-utils
+    dpkg
     makeWrapper
   ];
 
@@ -59,28 +64,20 @@ stdenv.mkDerivation (finalAttrs: {
     libgbm
   ];
 
-  unpackPhase = ''
-    ar x $src
-    tar xf data.tar.xz
-  '';
-
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out
-    cp -r usr/* $out/
-
+    rm -r usr/share/icons
+    desktop-file-edit usr/share/applications/eusoft-eudic.desktop \
+      --set-key="Exec" --set-value="eudic %F"
+    mkdir -p $out/bin
+    cp -r usr/share $out/share
     makeWrapper $out/share/eusoft-eudic/eudic $out/bin/eudic \
       --inherit-argv0
 
     runHook postInstall
   '';
 
-  postFixup = ''
-    substituteInPlace $out/share/applications/eusoft-eudic.desktop \
-      --replace-fail '/usr/share/eusoft-eudic/AppRun' 'eudic'
-  '';
-
   meta = {
     description = "Authoritative English Dictionary Software Essential Tools for English Learners";
     homepage = "https://www.eudic.net/v4/en/app/eudic";
