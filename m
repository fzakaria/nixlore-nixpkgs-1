From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mangayomi: refactor
Date: Fri, 14 Feb 2025 16:44:32 +0000
Message-ID: <382094.patch.a1a6862929e6@nixpkgs.nixlore.dev>
In-Reply-To: <382094@nixpkgs.nixlore.dev>
References: <382094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382094/commits/a1a6862929e6531132d1128828ccbadadd399d6b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mangayomi/package.nix | 37 ++++++++++++++++-----------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ma/mangayomi/package.nix b/pkgs/by-name/ma/mangayomi/package.nix
index b7347d6f09b6..38d6868fa990 100644
--- a/pkgs/by-name/ma/mangayomi/package.nix
+++ b/pkgs/by-name/ma/mangayomi/package.nix
@@ -1,8 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  flutter324,
-  pkg-config,
+  flutter327,
   webkitgtk_4_1,
   mpv,
   rustPlatform,
@@ -11,27 +10,42 @@
   makeDesktopItem,
   replaceVars,
 }:
+
 let
   pname = "mangayomi";
   version = "0.3.8";
+
   src = fetchFromGitHub {
     owner = "kodjodevf";
     repo = "mangayomi";
     tag = "v${version}";
     hash = "sha256-TOCDGmJ5tlpcGS8NeVdIdx946rM1/ItQVY9OnDS6uZ0=";
   };
+
+  metaCommon = {
+    changelog = "https://github.com/kodjodevf/mangayomi/releases/tag/v${version}";
+    description = "Read manga and stream anime from a variety of sources including BitTorrent";
+    homepage = "https://github.com/kodjodevf/mangayomi";
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.linux;
+  };
+
   rustDep = rustPlatform.buildRustPackage {
     inherit pname version src;
 
     sourceRoot = "${src.name}/rust";
 
     useFetchCargoVendor = true;
+
     cargoHash = "sha256-Qzq1FyWtUy1533/S1KS8XEou5nAnq0O0Vxxlt+Iv8OQ=";
 
     passthru.libraryPath = "lib/librust_lib_mangayomi.so";
+
+    meta = metaCommon;
   };
 in
-flutter324.buildFlutterApplication {
+flutter327.buildFlutterApplication {
   inherit pname version src;
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
@@ -63,13 +77,12 @@ flutter324.buildFlutterApplication {
   gitHashes = {
     desktop_webview_window = "sha256-wRxQPlJZZe4t2C6+G5dMx3+w8scxWENLwII08dlZ4IA=";
     flutter_qjs = "sha256-m+Z0bCswylfd1E2Y6X6bdPivkSlXUxO4J0Icbco+/0A=";
-    media_kit_libs_windows_video = "sha256-SYVVOR6vViAsDH5MclInJk8bTt/Um4ccYgYDFrb5LBk=";
-    media_kit_native_event_loop = "sha256-SYVVOR6vViAsDH5MclInJk8bTt/Um4ccYgYDFrb5LBk=";
-    media_kit_video = "sha256-SYVVOR6vViAsDH5MclInJk8bTt/Um4ccYgYDFrb5LBk=";
+    media_kit_libs_windows_video = "sha256-bRwDrK6YdQGuXnxyIaNtvRoubl3i42ksaDsggAwgB80=";
+    media_kit_video = "sha256-bRwDrK6YdQGuXnxyIaNtvRoubl3i42ksaDsggAwgB80=";
+    media_kit = "sha256-bRwDrK6YdQGuXnxyIaNtvRoubl3i42ksaDsggAwgB80=";
   };
 
   nativeBuildInputs = [
-    pkg-config
     copyDesktopItems
   ];
 
@@ -101,7 +114,7 @@ flutter324.buildFlutterApplication {
   '';
 
   extraWrapProgramArgs = ''
-    --prefix LD_LIBRARY_PATH : "$out/app/${pname}/lib"
+    --prefix LD_LIBRARY_PATH : $out/app/mangayomi/lib
   '';
 
   passthru = {
@@ -109,13 +122,7 @@ flutter324.buildFlutterApplication {
     updateScript = ./update.sh;
   };
 
-  meta = {
-    changelog = "https://github.com/kodjodevf/mangayomi/releases/tag/v${version}";
-    description = "Read manga and stream anime from a variety of sources including BitTorrent";
-    homepage = "https://github.com/kodjodevf/mangayomi";
+  meta = metaCommon // {
     mainProgram = "mangayomi";
-    license = with lib.licenses; [ asl20 ];
-    maintainers = with lib.maintainers; [ ];
-    platforms = lib.platforms.linux;
   };
 }
