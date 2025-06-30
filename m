From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/30] trial: usr/lib/$pname -> opt/$pname per archlinux/electron_pkg_guide
Date: Mon, 30 Jun 2025 15:14:45 +0000
Message-ID: <421273.patch.1d40b6d73007@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/1d40b6d73007f71198769e5f688d6d8f00741c51
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia-ide/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
index cfde9fa8dfe6..376da3c646e1 100644
--- a/pkgs/by-name/th/theia-ide/package.nix
+++ b/pkgs/by-name/th/theia-ide/package.nix
@@ -171,22 +171,21 @@ stdenv.mkDerivation rec {
     pushd ./applications/electron/dist/linux-unpacked
 
     # Create directory
-    install --directory --mode 755 "$out/usr/lib/$pname"
+    install --directory --mode 755 "$out/opt/$pname"
 
     # Source code (command-line symlinks dereferenced, if any) and plugins
     cp --recursive -H --no-preserve=ownership --preserve=mode \
       ./* \
-      "$out/usr/lib/$pname" \
+      "$out/opt/$pname" \
       ;
       # lib node_modules package.json \
       # plugins \
-    chmod --recursive a+rX,go-w "$out/usr/lib/$pname"
+    chmod --recursive a+rX,go-w "$out/opt/$pname"
 
     install --verbose -D --mode 444 \
       ./resources/app/resources/icons/WindowIcon/512-512.png \
       "$out/share/pixmaps/$pname.png" \
       ;
-      # "$out/usr/share/pixmaps/$pname.png" \
 
     popd
 
@@ -194,15 +193,14 @@ stdenv.mkDerivation rec {
       --target-directory "$out/share/licenses/$pname" \
       LICENSE* \
       ;
-      # --target-directory "$out/usr/share/licenses/$pname" \
 
-    makeWrapper '${electron}/bin/electron' "$out/usr/lib/$pname/theia-ide" \
+    makeWrapper '${electron}/bin/electron' "$out/opt/$pname/theia-ide" \
       --add-flags "$out/usr/lib/$pname/resources/app/" \
       ;
 
     install --verbose -D --mode 755 \
       --target-directory $out/bin/ \
-      $out/usr/lib/$pname/theia-ide{,-electron-app} \
+      $out/opt/$pname/theia-ide{,-electron-app} \
       ;
 
     # # Fix chrome-sandbox permissions
