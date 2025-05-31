From: "ifurther" <55025025+ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.echo: change qt version 6 -> 5, for glue-qt need qt5
Date: Sat, 31 May 2025 18:26:02 +0000
Message-ID: <412734.patch.5c87aafbc758@nixpkgs.nixlore.dev>
In-Reply-To: <412734@nixpkgs.nixlore.dev>
References: <412734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412734/commits/5c87aafbc7582f311aa7a5004ebdbf3a372b4267
X-GitHub-Login: ifurther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/echo/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/echo/default.nix b/pkgs/development/python-modules/echo/default.nix
index 71bdcd1b40a4..e8386cf89251 100644
--- a/pkgs/development/python-modules/echo/default.nix
+++ b/pkgs/development/python-modules/echo/default.nix
@@ -7,9 +7,9 @@
   setuptools-scm,
   libxcrypt,
   numpy,
-  qt6,
+  qt5,
   qtpy,
-  pyqt6,
+  pyqt5,
   pytestCheckHook,
   pytest-cov-stub,
 }:
@@ -31,16 +31,16 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     setuptools
     setuptools-scm
-    qt6.wrapQtAppsHook
+    qt5.wrapQtAppsHook
   ];
 
   buildInputs = lib.optionals (pythonOlder "3.9") [ libxcrypt ];
 
   propagatedBuildInputs = [
-    qt6.qtconnectivity
-    qt6.qtbase
-    qt6.qttools
-    pyqt6
+    qt5.qtconnectivity
+    qt5.qtbase
+    qt5.qttools
+    pyqt5
     numpy
     qtpy
   ];
