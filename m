From: "Mika Dede" <me@mde.de.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xairedit: init at 1.8.1
Date: Sat, 11 May 2024 22:28:41 +0000
Message-ID: <310943.patch.3e72f824c3c1@nixpkgs.nixlore.dev>
In-Reply-To: <310943@nixpkgs.nixlore.dev>
References: <310943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310943/commits/3e72f824c3c197a6f286ec4d92ebd8087dfad7cb
X-GitHub-Login: xervon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/midas/generic.nix  | 55 +++++++++++++++-------
 pkgs/applications/audio/midas/xairedit.nix | 10 ++++
 pkgs/top-level/all-packages.nix            |  2 +
 3 files changed, 51 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/applications/audio/midas/xairedit.nix

diff --git a/pkgs/applications/audio/midas/generic.nix b/pkgs/applications/audio/midas/generic.nix
index fa5a7b5e46a3..df5bb6c5609c 100644
--- a/pkgs/applications/audio/midas/generic.nix
+++ b/pkgs/applications/audio/midas/generic.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, lib, libX11, libXext, alsa-lib, freetype, brand, type, version, homepage, url, sha256, ... }:
+{ stdenv, fetchurl, lib, makeDesktopItem, copyDesktopItems, libX11, libXext, alsa-lib, freetype, curlFull, libGL, brand, type, version, homepage, url, sha256, ... }:
 stdenv.mkDerivation rec {
   pname = "${lib.toLower type}-edit";
   inherit version;
@@ -12,25 +12,48 @@ stdenv.mkDerivation rec {
   dontBuild = true;
   dontStrip = true;
 
+  nativeBuildInputs = [
+    copyDesktopItems
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "${pname}";
+      exec = "${pname}";
+      icon = "${pname}";
+      desktopName = "${brand} ${type} Edit";
+      categories = [ "AudioVideo" "Audio" ];
+      startupWMClass = "${type}-Edit";
+    })
+  ];
+
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     cp ${type}-Edit $out/bin/${pname}
+
+    runHook postInstall
   '';
-  preFixup = let
-    # we prepare our library path in the let clause to avoid it become part of the input of mkDerivation
-    libPath = lib.makeLibraryPath [
-      libX11           # libX11.so.6
-      libXext          # libXext.so.6
-      alsa-lib          # libasound.so.2
-      freetype         # libfreetype.so.6
-      stdenv.cc.cc.lib # libstdc++.so.6
-    ];
-  in ''
-    patchelf \
-      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      --set-rpath "${libPath}" \
-      $out/bin/${pname}
-  '';
+  preFixup =
+    let
+      # we prepare our library path in the let clause to avoid it become part of the input of mkDerivation
+      libPath = lib.makeLibraryPath [
+        libX11 # libX11.so.6
+        libXext # libXext.so.6
+        alsa-lib # libasound.so.2
+        freetype # libfreetype.so.6
+        stdenv.cc.cc.lib # libstdc++.so.6
+        curlFull # libcurl.so.4
+        libGL # libGL.so.1
+      ];
+    in
+    ''
+      patchelf \
+        --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        --set-rpath "${libPath}" \
+        $out/bin/${pname}
+    '';
 
   meta = with lib; {
     inherit homepage;
diff --git a/pkgs/applications/audio/midas/xairedit.nix b/pkgs/applications/audio/midas/xairedit.nix
new file mode 100644
index 000000000000..4bfa6ab9f98c
--- /dev/null
+++ b/pkgs/applications/audio/midas/xairedit.nix
@@ -0,0 +1,10 @@
+{ callPackage, ... } @ args:
+
+callPackage ./generic.nix (args // rec {
+  brand = "Behringer";
+  type = "X-AIR";
+  version = "1.8.1";
+  url = "https://mediadl.musictribe.com/download/software/behringer/XAIR/${version}/X-AIR-Edit_LINUX_${version}.tar.gz";
+  sha256 = "sha256-vFy3/iAsGs1IlBSYAX5zTghbPtBfFCUtqVFxfMsFCGY=";
+  homepage = "https://www.behringer.com/product.html?modelCode=0605-AAD";
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b406a5a718bf..bbee03dd832f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35613,6 +35613,8 @@ with pkgs;
 
   x42-plugins = callPackage ../applications/audio/x42-plugins { };
 
+  xairedit = callPackage ../applications/audio/midas/xairedit.nix { };
+
   xannotate = callPackage ../tools/X11/xannotate { };
 
   xaos = libsForQt5.callPackage ../applications/graphics/xaos { };
