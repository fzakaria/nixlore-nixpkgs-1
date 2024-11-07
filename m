From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hiddify-app: remove customSourceBuilders
Date: Thu, 07 Nov 2024 03:50:27 +0000
Message-ID: <354133.patch.544c62571409@nixpkgs.nixlore.dev>
In-Reply-To: <354133@nixpkgs.nixlore.dev>
References: <354133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354133/commits/544c62571409d56a3eb651294bfb18971cc46415
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hiddify-app/package.nix | 34 +++----------------------
 1 file changed, 4 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/hi/hiddify-app/package.nix b/pkgs/by-name/hi/hiddify-app/package.nix
index 172c4d65bc34..848e52fe5f8e 100644
--- a/pkgs/by-name/hi/hiddify-app/package.nix
+++ b/pkgs/by-name/hi/hiddify-app/package.nix
@@ -5,8 +5,6 @@
   flutter,
   buildGoModule,
   libayatana-appindicator,
-  stdenv,
-  fetchurl,
   makeDesktopItem,
   copyDesktopItems,
   wrapGAppsHook3,
@@ -14,12 +12,12 @@
 }:
 let
   pname = "hiddify-app";
-  version = "2.5.7-unstable-2024-10-30";
+  version = "2.5.7-unstable-2024-11-18";
   src = fetchFromGitHub {
     owner = "hiddify";
     repo = "hiddify-app";
-    rev = "0144cddf670df11d1586a0dc76483f4c4f5b4230";
-    hash = "sha256-bjZkc0H0409YxM6AGrhm6gPaKNj/9SiVs0AUPoLJX+o=";
+    rev = "9d3de0ae2ea2687f189f75fa2a9196a035a0bb32";
+    hash = "sha256-P04A14lFfgvl0kkxMsNXNaHnwfJ3AWkhrfI7VMESGHc=";
     fetchSubmodules = true;
   };
   libcore = buildGoModule rec {
@@ -71,10 +69,6 @@ let
       maintainers = with lib.maintainers; [ aucub ];
     };
   };
-  sqlite-autoconf = fetchurl {
-    url = "https://sqlite.org/2024/sqlite-autoconf-3460000.tar.gz";
-    hash = "sha256-b45qezNSc3SIFvmztiu9w3Koid6HgtfwSMZTpEdBen0=";
-  };
 in
 flutter.buildFlutterApplication {
   inherit pname version src;
@@ -92,26 +86,6 @@ flutter.buildFlutterApplication {
     copyDesktopItems
   ];
 
-  customSourceBuilders = {
-    sqlite3_flutter_libs =
-      { version, src, ... }:
-      stdenv.mkDerivation rec {
-        pname = "sqlite3_flutter_libs";
-        inherit version src;
-        inherit (src) passthru;
-        postPatch = ''
-          substituteInPlace linux/CMakeLists.txt \
-            --replace-fail "https://sqlite.org/2024/sqlite-autoconf-3460000.tar.gz" "file://${sqlite-autoconf}"
-        '';
-        installPhase = ''
-          runHook preInstall
-          mkdir $out
-          cp -a ./* $out/
-          runHook postInstall
-        '';
-      };
-  };
-
   postPatch = ''
     substituteInPlace ./linux/my_application.cc \
       --replace-fail "./hiddify.png" "${placeholder "out"}/share/pixmaps/hiddify.png"
@@ -126,7 +100,7 @@ flutter.buildFlutterApplication {
 
   postInstall = ''
     mkdir -p $out/share/pixmaps/
-    cp ./assets/images/source/ic_launcher_border.png $out/share/pixmaps/hiddify.png
+    install -Dm0644 ./assets/images/source/ic_launcher_border.png $out/share/pixmaps/hiddify.png
   '';
 
   desktopItems = [
