From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jhentai: refactor
Date: Sat, 29 Mar 2025 13:17:07 +0000
Message-ID: <394316.patch.4025cc8f01aa@nixpkgs.nixlore.dev>
In-Reply-To: <394316@nixpkgs.nixlore.dev>
References: <394316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394316/commits/4025cc8f01aa070dc4150c6b168cbfac53e28837
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jh/jhentai/package.nix | 35 +++++++++++++----------------
 1 file changed, 15 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/jh/jhentai/package.nix b/pkgs/by-name/jh/jhentai/package.nix
index 29dd05aaec5e..48296a1fe6a2 100644
--- a/pkgs/by-name/jh/jhentai/package.nix
+++ b/pkgs/by-name/jh/jhentai/package.nix
@@ -2,8 +2,7 @@
   autoPatchelfHook,
   lib,
   fetchFromGitHub,
-  flutter,
-  pkg-config,
+  flutter324,
   webkitgtk_4_1,
   runCommand,
   yq,
@@ -11,7 +10,8 @@
   _experimental-update-script-combinators,
   gitUpdater,
 }:
-flutter.buildFlutterApplication rec {
+
+flutter324.buildFlutterApplication rec {
   pname = "jhentai";
   version = "8.0.5";
 
@@ -24,20 +24,6 @@ flutter.buildFlutterApplication rec {
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  postUnpack = ''
-    substituteInPlace $sourceRoot/linux/my_application.cc \
-      --replace-fail "gtk_widget_realize(GTK_WIDGET(window))" "gtk_widget_show(GTK_WIDGET(window))"
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    webkitgtk_4_1
-  ];
-
   gitHashes = {
     desktop_webview_window = "sha256-QDlumlZ3pbmBRkMSJJVgz8HcCdANzV3cU142URvkY1w=";
     dio = "sha256-eHGAV/yIqTaC/wJeSXiPwonPePq+GT1u1dgjbBrW8OI=";
@@ -50,17 +36,26 @@ flutter.buildFlutterApplication rec {
     photo_view = "sha256-k/+ncCzGkF4XmFpo3wmJOQbElSh2r+SlyeI3M9yDFtM=";
   };
 
+  postPatch = ''
+    substituteInPlace linux/my_application.cc \
+      --replace-fail "gtk_widget_realize" "gtk_widget_show"
+  '';
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [ webkitgtk_4_1 ];
+
   flutterBuildFlags = [
     "--target lib/src/main.dart"
   ];
 
   postInstall = ''
-    install -Dm644 ./linux/assets/top.jtmonster.jhentai.desktop $out/share/applications/top.jtmonster.jhentai.desktop
-    install -Dm644 ./assets/icon_512.png $out/share/icons/hicolor/512x512/apps/top.jtmonster.jhentai.png
+    install -Dm644 linux/assets/top.jtmonster.jhentai.desktop $out/share/applications/jhentai.desktop
+    install -Dm644 assets/icon/JHenTai_512.png $out/share/icons/hicolor/512x512/apps/top.jtmonster.jhentai.png
   '';
 
   extraWrapProgramArgs = ''
-    --prefix LD_LIBRARY_PATH : "$out/app/${pname}/lib"
+    --prefix LD_LIBRARY_PATH : $out/app/jhentai/lib
   '';
 
   passthru = {
