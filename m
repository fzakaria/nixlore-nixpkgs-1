From: "Axel Karjalainen" <axel@axka.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] anytype: fix single instance detection and specify URL in .desktop file
Date: Sun, 25 May 2025 10:00:31 +0000
Message-ID: <410753.patch.95ee32e5d8fa@nixpkgs.nixlore.dev>
In-Reply-To: <410753@nixpkgs.nixlore.dev>
References: <410753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410753/commits/95ee32e5d8fa0c7f049baa4bfa30f932a74ce835
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 09ccea24249c19d7dbd7494a588c60d09111ad4f)
---
 ...instance-detection-when-not-packaged.patch | 25 +++++++++++++++++++
 pkgs/by-name/an/anytype/package.nix           |  3 ++-
 2 files changed, 27 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/an/anytype/0001-fix-single-instance-detection-when-not-packaged.patch

diff --git a/pkgs/by-name/an/anytype/0001-fix-single-instance-detection-when-not-packaged.patch b/pkgs/by-name/an/anytype/0001-fix-single-instance-detection-when-not-packaged.patch
new file mode 100644
index 000000000000..6e09070d72eb
--- /dev/null
+++ b/pkgs/by-name/an/anytype/0001-fix-single-instance-detection-when-not-packaged.patch
@@ -0,0 +1,25 @@
+From 0622b4b5497d8bd923eb0d6dd3f917dfcbda9d53 Mon Sep 17 00:00:00 2001
+From: Axel Karjalainen <axel@axka.fi>
+Date: Thu, 22 May 2025 22:38:14 +0300
+Subject: [PATCH] fix: single instance detection when not packaged
+
+---
+ electron.js | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/electron.js b/electron.js
+index d70f20f..158bb93 100644
+--- a/electron.js
++++ b/electron.js
+@@ -76,7 +76,7 @@ if (is.development && !port) {
+ 	return;
+ };
+ 
+-if (app.isPackaged && !app.requestSingleInstanceLock()) {
++if (!is.development && !app.requestSingleInstanceLock()) {
+ 	Api.exit(mainWindow, '' ,false);
+ 	return;
+ };
+-- 
+2.49.0
+
diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index 98d1511c80f9..d59a40637481 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -52,6 +52,7 @@ buildNpmPackage {
 
   patches = [
     ./0001-feat-update-Disable-auto-checking-for-updates-and-updating-manually.patch
+    ./0001-fix-single-instance-detection-when-not-packaged.patch
   ];
 
   buildPhase = ''
@@ -101,7 +102,7 @@ buildNpmPackage {
   desktopItems = [
     (makeDesktopItem {
       name = "anytype";
-      exec = "anytype";
+      exec = "anytype %U";
       icon = "anytype";
       desktopName = "Anytype";
       comment = description;
