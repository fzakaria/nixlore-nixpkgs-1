From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] linien-gui: modernize arguments
Date: Tue, 22 Apr 2025 10:30:26 +0000
Message-ID: <400799.patch.6ed57d9281ea@nixpkgs.nixlore.dev>
In-Reply-To: <400799@nixpkgs.nixlore.dev>
References: <400799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400799/commits/6ed57d9281ead9b728189bac5ff0c37b0c81477c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linien-gui/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/linien-gui/package.nix b/pkgs/by-name/li/linien-gui/package.nix
index f0262a540554..62461c26af03 100644
--- a/pkgs/by-name/li/linien-gui/package.nix
+++ b/pkgs/by-name/li/linien-gui/package.nix
@@ -12,14 +12,12 @@ python3.pkgs.buildPythonApplication rec {
 
   sourceRoot = "${src.name}/linien-gui";
 
-  nativeBuildInputs =
-    with python3.pkgs;
-    [
-      setuptools
-    ]
-    ++ [
-      qt5.wrapQtAppsHook
-    ];
+  build-system = with python3.pkgs; [
+    setuptools
+  ];
+  nativeBuildInputs = [
+    qt5.wrapQtAppsHook
+  ];
 
   # Makes qt-wayland appear in the qt paths injected by the wrapper - helps users
   # with `QT_QPA_PLATFORM=wayland` in their environment.
@@ -27,7 +25,7 @@ python3.pkgs.buildPythonApplication rec {
     qt5.qtwayland
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     appdirs
     click
     pyqtgraph
