From: "Pavel Sobolev" <contact@paveloom.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nekoray: 3.26 -> 4.0.1
Date: Thu, 26 Dec 2024 17:42:01 +0000
Message-ID: <368385.patch.3f076503a885@nixpkgs.nixlore.dev>
In-Reply-To: <368385@nixpkgs.nixlore.dev>
References: <368385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368385/commits/3f076503a8857e350f9638fff50ad8f2a2377467
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nekoray/nekobox-core.nix  |  3 +-
 pkgs/by-name/ne/nekoray/nekoray-core.nix  | 26 --------
 pkgs/by-name/ne/nekoray/package.nix       | 75 +++++++++--------------
 pkgs/by-name/ne/nekoray/use-appdata.patch | 27 ++++++++
 4 files changed, 56 insertions(+), 75 deletions(-)
 delete mode 100644 pkgs/by-name/ne/nekoray/nekoray-core.nix
 create mode 100644 pkgs/by-name/ne/nekoray/use-appdata.patch

diff --git a/pkgs/by-name/ne/nekoray/nekobox-core.nix b/pkgs/by-name/ne/nekoray/nekobox-core.nix
index 43663ac9797e..1472272b3354 100644
--- a/pkgs/by-name/ne/nekoray/nekobox-core.nix
+++ b/pkgs/by-name/ne/nekoray/nekobox-core.nix
@@ -12,12 +12,11 @@ buildGoModule rec {
 
   postPatch = ''
     cp -r --no-preserve=all ${extraSources.libneko} ../../../../libneko
-    cp -r --no-preserve=all ${extraSources.sing-box-extra} ../../../../sing-box-extra
     cp -r --no-preserve=all ${extraSources.sing-box} ../../../../sing-box
     cp -r --no-preserve=all ${extraSources.sing-quic} ../../../../sing-quic
   '';
 
-  vendorHash = "sha256-q/Co67AwJVElJnEY2O0SLLUzwlGiqazKu+fD/nnbrTk=";
+  vendorHash = "sha256-eHqCu0pmvITqGF5hs7mj2IcAU0wSTBjh/7kQ3en+gEY=";
 
   ldflags = [
     "-w"
diff --git a/pkgs/by-name/ne/nekoray/nekoray-core.nix b/pkgs/by-name/ne/nekoray/nekoray-core.nix
deleted file mode 100644
index 0488bc713e57..000000000000
--- a/pkgs/by-name/ne/nekoray/nekoray-core.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  buildGoModule,
-  version,
-  src,
-  extraSources,
-}:
-
-buildGoModule rec {
-  pname = "nekoray-core";
-  inherit version src;
-  sourceRoot = "${src.name}/go/cmd/nekoray_core";
-
-  postPatch = ''
-    cp -r --no-preserve=all ${extraSources.libneko} ../../../../libneko
-    cp -r --no-preserve=all ${extraSources.Xray-core} ../../../../Xray-core
-  '';
-
-  vendorHash = "sha256-gxp5oI7qO+bdSe8Yrb9I4Wkl5TqqZeIhzcQDg1OpRkc=";
-
-  ldflags = [
-    "-w"
-    "-s"
-    "-X github.com/matsuridayo/libneko/neko_common.Version_neko=${version}"
-    "-X github.com/matsuridayo/libneko/neko_common.Version_v2ray=${extraSources.Xray-core.rev}"
-  ];
-}
diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
index 5b648feddb1c..3111d9e6ae2b 100644
--- a/pkgs/by-name/ne/nekoray/package.nix
+++ b/pkgs/by-name/ne/nekoray/package.nix
@@ -3,14 +3,17 @@
   stdenv,
   fetchFromGitHub,
   libsForQt5,
+
   cmake,
   ninja,
+
   protobuf,
   yaml-cpp,
   zxing-cpp,
+
   callPackage,
-  makeDesktopItem,
   copyDesktopItems,
+  makeDesktopItem,
 
   v2ray-geoip,
   v2ray-domain-list-community,
@@ -31,32 +34,20 @@ let
 
   extraSources = {
     # revs found in https://github.com/MatsuriDayo/nekoray/blob/<version>/libs/get_source_env.sh
-    Xray-core = fetchSource {
-      name = "Xray-core";
-      rev = "01208225ee7e508044cca8eb6776a117bcecd997";
-      hash = "sha256-R66i9MITdE9JlhD4wV0EitKPxyahQqDNpunUxVTmupA=";
-    };
-    sing-box-extra = fetchSource {
-      name = "sing-box-extra";
-      rev = "d31d6da26a51a929349e0d75fd89dccbe20d1268";
-      hash = "sha256-YlzMAff8VOZGyCP7ksjcmoBDHT5llTYwwXIrs+qO5P4=";
+    libneko = fetchSource {
+      name = "libneko";
+      rev = "1c47a3af71990a7b2192e03292b4d246c308ef0b";
+      hash = "sha256-9ftRh8K4z7m265dbEwWSBeNiwznnNl/FolVv4rZ4C8E=";
     };
-
-    # revs found in https://github.com/MatsuriDayo/sing-box-extra/blob/<sing-box-extra.rev>/libs/get_source_env.sh
     sing-box = fetchSource {
       name = "sing-box";
-      rev = "64f4eed2c667d9ff1e52a84233dee0e2ca32c17e";
-      hash = "sha256-jIg/+fvTn46h6tE6YXtov+ZaBD/ywApTZbzHlT5v4lM=";
+      rev = "06557f6cef23160668122a17a818b378b5a216b5";
+      hash = "sha256-WyDYOY9udumTlf9ZNOYWKsPmJz3W/wp5kZYJkmvqokk=";
     };
     sing-quic = fetchSource {
       name = "sing-quic";
-      rev = "e396733db4de15266f0cfdb43c392aca0759324a";
-      hash = "sha256-un5NtZPRx1QAjwNhXkR9OVGldtfM1jQoNRUzt9oilUE=";
-    };
-    libneko = fetchSource {
-      name = "libneko";
-      rev = "5277a5bfc889ee7a89462695b0e678c1bd4909b1";
-      hash = "sha256-6dlWDzI9ox4PQzEtJNgwA0pXmPC7fGrGId88Zl+1gpw=";
+      rev = "b49ce60d9b3622d5238fee96bfd3c5f6e3915b42";
+      hash = "sha256-U6v7ts2b9Kzp+U/hOR7b8JM42diOW2PV6lA9EDFoZRo=";
     };
   };
 
@@ -69,28 +60,30 @@ let
 
   installGeodata = lib.concatStringsSep "\n" (
     lib.mapAttrsToList (filename: file: ''
-      install -Dm644 ${file} "$out/share/nekoray/${filename}"
+      install -Dm644 ${file} "$out/share/nekobox/${filename}"
     '') geodata
   );
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nekoray";
-  version = "3.26";
+  version = "4.0.1";
 
   src = fetchSource {
     name = "nekoray";
     rev = finalAttrs.version;
-    hash = "sha256-fDm6fCI6XA4DHKCN3zm9B7Qbdh3LTHYGK8fPmeEnhjI=";
+    hash = "sha256-AaL/mROOciU42A6VDhsi6o0wUIReu0OWibEjKveHym8=";
     fetchSubmodules = true;
   };
 
+  patches = [ ./use-appdata.patch ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
-    libsForQt5.wrapQtAppsHook
     cmake
-    ninja
     copyDesktopItems
+    libsForQt5.wrapQtAppsHook
+    ninja
   ];
 
   buildInputs = [
@@ -103,24 +96,19 @@ stdenv.mkDerivation (finalAttrs: {
     zxing-cpp
   ];
 
-  # NKR_PACKAGE makes sure the app uses the user's config directory to store it's non-static content
-  # it's essentially the same as always setting the -appdata flag when running the program
-  cmakeFlags = [ (lib.cmakeBool "NKR_PACKAGE" true) ];
-
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 nekoray "$out/share/nekoray/nekoray"
+    install -Dm755 nekobox "$out/share/nekobox/nekobox"
     mkdir -p "$out/bin"
-    ln -s "$out/share/nekoray/nekoray" "$out/bin"
+    ln -s "$out/share/nekobox/nekobox" "$out/bin"
 
     # nekoray looks for other files and cores in the same directory it's located at
-    ln -s ${finalAttrs.passthru.nekoray-core}/bin/nekoray_core "$out/share/nekoray/nekoray_core"
-    ln -s ${finalAttrs.passthru.nekobox-core}/bin/nekobox_core "$out/share/nekoray/nekobox_core"
+    ln -s ${finalAttrs.passthru.nekobox-core}/bin/nekobox_core "$out/share/nekobox/nekobox_core"
 
     ${installGeodata}
 
-    install -Dm644 "$src/res/public/nekoray.png" "$out/share/icons/hicolor/256x256/apps/nekoray.png"
+    install -Dm644 "$src/res/public/nekobox.png" "$out/share/icons/hicolor/256x256/apps/nekobox.png"
 
     runHook postInstall
   '';
@@ -128,15 +116,12 @@ stdenv.mkDerivation (finalAttrs: {
   desktopItems = [
     (makeDesktopItem {
       name = "nekoray";
-      desktopName = "nekoray";
-      exec = "nekoray";
-      icon = "nekoray";
+      desktopName = "NekoRay";
+      exec = "nekobox";
+      icon = "nekobox";
       comment = finalAttrs.meta.description;
       terminal = false;
-      categories = [
-        "Network"
-        "Application"
-      ];
+      categories = [ "Network" ];
     })
   ];
 
@@ -145,17 +130,13 @@ stdenv.mkDerivation (finalAttrs: {
       inherit (finalAttrs) src version;
       inherit extraSources;
     };
-    nekoray-core = callPackage ./nekoray-core.nix {
-      inherit (finalAttrs) src version;
-      inherit extraSources;
-    };
   };
 
   meta = {
     description = "Qt based cross-platform GUI proxy configuration manager";
     homepage = "https://github.com/MatsuriDayo/nekoray";
     license = lib.licenses.gpl3Plus;
-    mainProgram = "nekoray";
+    mainProgram = "nekobox";
     maintainers = with lib.maintainers; [ tomasajt ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/ne/nekoray/use-appdata.patch b/pkgs/by-name/ne/nekoray/use-appdata.patch
new file mode 100644
index 000000000000..2299949bb51a
--- /dev/null
+++ b/pkgs/by-name/ne/nekoray/use-appdata.patch
@@ -0,0 +1,27 @@
+From 4982b3ffa18ef7bfa5ef14f7bfa67b0c4bfe56f7 Mon Sep 17 00:00:00 2001
+From: Pavel Sobolev <contact@paveloom.dev>
+Date: Thu, 26 Dec 2024 19:47:37 +0300
+Subject: [PATCH] Use AppData.
+
+See https://github.com/MatsuriDayo/nekoray/issues/1416.
+---
+ main/main.cpp | 2 --
+ 1 file changed, 2 deletions(-)
+
+diff --git a/main/main.cpp b/main/main.cpp
+index b14f04f..30ba0a7 100644
+--- a/main/main.cpp
++++ b/main/main.cpp
+@@ -91,9 +91,7 @@ int main(int argc, char* argv[]) {
+     if (NekoGui::dataStore->argv.contains("-debug")) NekoGui::dataStore->flag_debug = true;
+     if (NekoGui::dataStore->argv.contains("-flag_restart_tun_on")) NekoGui::dataStore->flag_restart_tun_on = true;
+     if (NekoGui::dataStore->argv.contains("-flag_reorder")) NekoGui::dataStore->flag_reorder = true;
+-#ifdef NKR_CPP_USE_APPDATA
+     NekoGui::dataStore->flag_use_appdata = true; // Example: Package & MacOS
+-#endif
+ #ifdef NKR_CPP_DEBUG
+     NekoGui::dataStore->flag_debug = true;
+ #endif
+-- 
+2.47.0
+
