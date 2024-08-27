From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepin.dde-qt-dbus-factory: 6.0.0 -> 6.0.1
Date: Tue, 27 Aug 2024 06:50:54 +0000
Message-ID: <337649.patch.68537989ced5@nixpkgs.nixlore.dev>
In-Reply-To: <337649@nixpkgs.nixlore.dev>
References: <337649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337649/commits/68537989ced520044acf76281cea360ada8627b0
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../library/dde-qt-dbus-factory/default.nix   | 27 +++++++++----------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/desktops/deepin/library/dde-qt-dbus-factory/default.nix b/pkgs/desktops/deepin/library/dde-qt-dbus-factory/default.nix
index 9c14bf1379bb..bcfcef845b6e 100644
--- a/pkgs/desktops/deepin/library/dde-qt-dbus-factory/default.nix
+++ b/pkgs/desktops/deepin/library/dde-qt-dbus-factory/default.nix
@@ -2,32 +2,30 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  qmake,
-  qtbase,
-  wrapQtAppsHook,
+  libsForQt5,
   python3,
   dtkcore,
 }:
 
 stdenv.mkDerivation rec {
   pname = "dde-qt-dbus-factory";
-  version = "6.0.0";
+  version = "6.0.1";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    hash = "sha256-9r5thJJjEZAuDT0N/m1gcr0Faa8WpZOtGKDYuZEvJis=";
+    hash = "sha256-B9SrApvjTIW2g9VayrmCsWXS9Gkg55Voi1kPP+KYp3s=";
   };
 
   nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
+    libsForQt5.qmake
+    libsForQt5.wrapQtAppsHook
     python3
   ];
 
   buildInputs = [
-    qtbase
+    libsForQt5.qtbase
     dtkcore
   ];
 
@@ -38,17 +36,16 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace libdframeworkdbus/libdframeworkdbus.pro \
-     --replace "/usr" ""
-
+      --replace-fail "/usr" ""
     substituteInPlace libdframeworkdbus/DFrameworkdbusConfig.in \
-      --replace "/usr/include" "$out/include"
+      --replace-fail "/usr/include" "$out/include"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Repo of auto-generated D-Bus source code which DDE used";
     homepage = "https://github.com/linuxdeepin/dde-qt-dbus-factory";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = teams.deepin.members;
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = lib.teams.deepin.members;
   };
 }
