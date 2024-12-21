From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux-wallpaperengine: disable aarch64-linux build on hydra
Date: Sat, 21 Dec 2024 16:25:23 +0000
Message-ID: <367149.patch.b6b34930fffb@nixpkgs.nixlore.dev>
In-Reply-To: <367149@nixpkgs.nixlore.dev>
References: <367149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367149/commits/b6b34930fffb06a377f871c2f4cfb830e71b3dce
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-wallpaperengine/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/linux-wallpaperengine/package.nix b/pkgs/by-name/li/linux-wallpaperengine/package.nix
index cca2ff0de454..770448dabf9d 100644
--- a/pkgs/by-name/li/linux-wallpaperengine/package.nix
+++ b/pkgs/by-name/li/linux-wallpaperengine/package.nix
@@ -54,7 +54,6 @@
   systemd,
   libdecor,
   autoPatchelfHook,
-  makeWrapper,
 }:
 let
   rpath = lib.makeLibraryPath [
@@ -113,7 +112,7 @@ let
       runHook preInstall
 
       cp -r . $out
-      chmod +w -R $out
+      chmod -R +w $out
       patchelf $out/${buildType}/libcef.so --set-rpath "${rpath}" --add-needed libudev.so
       patchelf $out/${buildType}/libGLESv2.so --set-rpath "${rpath}" --add-needed libGL.so.1
       patchelf $out/${buildType}/chrome-sandbox --set-interpreter $(cat $NIX_BINTOOLS/nix-support/dynamic-linker)
@@ -131,6 +130,7 @@ let
         "x86_64-linux"
         "aarch64-linux"
       ];
+      hydraPlatforms = [ "x86_64-linux" ]; # Hydra "aarch64-linux" fails with "Output limit exceeded"
     };
   };
 in
@@ -149,7 +149,6 @@ stdenv.mkDerivation rec {
     cmake
     pkg-config
     autoPatchelfHook
-    makeWrapper
   ];
 
   buildInputs = [
@@ -180,14 +179,14 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DCMAKE_BUILD_TYPE=${buildType}"
     "-DCEF_ROOT=${cef-bin}"
-    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/linux-wallpaperengine"
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/app/linux-wallpaperengine"
   ];
 
   preFixup = ''
-    patchelf --set-rpath "${lib.makeLibraryPath buildInputs}:${cef-bin}" $out/linux-wallpaperengine/linux-wallpaperengine
-    chmod 755 $out/linux-wallpaperengine/linux-wallpaperengine
+    patchelf --set-rpath "${lib.makeLibraryPath buildInputs}:${cef-bin}" $out/app/linux-wallpaperengine/linux-wallpaperengine
+    chmod 755 $out/app/linux-wallpaperengine/linux-wallpaperengine
     mkdir $out/bin
-    makeWrapper $out/linux-wallpaperengine/linux-wallpaperengine $out/bin/linux-wallpaperengine
+    ln -s $out/app/linux-wallpaperengine/linux-wallpaperengine $out/bin/linux-wallpaperengine
   '';
 
   meta = {
@@ -200,5 +199,6 @@ stdenv.mkDerivation rec {
       "x86_64-linux"
       "aarch64-linux"
     ];
+    hydraPlatforms = [ "x86_64-linux" ]; # Hydra "aarch64-linux" fails with "Output limit exceeded"
   };
 }
