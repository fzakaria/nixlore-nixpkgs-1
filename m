From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meteo-qt: 3.4 -> 4.2
Date: Thu, 08 May 2025 00:46:08 +0000
Message-ID: <405103.patch.389009009910@nixpkgs.nixlore.dev>
In-Reply-To: <405103@nixpkgs.nixlore.dev>
References: <405103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405103/commits/38900900991068eaf94674b9370a35b842f5b050
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dglent/meteo-qt/compare/refs/tags/v3.4...refs/tags/v4.2

Changelog: https://github.com/dglent/meteo-qt/blob/refs/tags/v4.2/CHANGELOG
---
 pkgs/by-name/me/meteo-qt/package.nix | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/me/meteo-qt/package.nix b/pkgs/by-name/me/meteo-qt/package.nix
index 26709f421b61..a967175c6a30 100644
--- a/pkgs/by-name/me/meteo-qt/package.nix
+++ b/pkgs/by-name/me/meteo-qt/package.nix
@@ -2,31 +2,40 @@
   lib,
   python3Packages,
   fetchFromGitHub,
-  qt5,
+  qt6,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "meteo-qt";
-  version = "3.4";
-  format = "setuptools";
+  version = "4.2";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dglent";
     repo = "meteo-qt";
     tag = "v${version}";
-    hash = "sha256-J9R6UGfj3vaPfn0vmjeRMsHryc/1pxoKyIE9wteVYbY=";
+    hash = "sha256-s02A5WwJffjbB497sXyugkIolqyK3OpEY7aBgnOBdbM=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "lrelease-pro-qt6" "${qt6.qttools}/libexec/lrelease-pro"
+  '';
+
   nativeBuildInputs = [
-    qt5.qttools
-    qt5.wrapQtAppsHook
+    qt6.qttools
+    qt6.wrapQtAppsHook
+    python3Packages.pyqt6
   ];
 
-  build-system = with python3Packages; [ sip ];
+  build-system = with python3Packages; [
+    setuptools
+    sip
+  ];
 
   dependencies = with python3Packages; [
     lxml
-    pyqt5
+    pyqt6
   ];
 
   postFixup = ''
