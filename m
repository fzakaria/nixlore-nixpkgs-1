From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] hydrus: cleanup
Date: Thu, 06 Mar 2025 09:41:48 +0000
Message-ID: <387547.patch.4ef36e6f2189@nixpkgs.nixlore.dev>
In-Reply-To: <387547@nixpkgs.nixlore.dev>
References: <387547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387547/commits/4ef36e6f218917fbf30f6dd668ed81b3a6652912
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydrus/package.nix | 38 +++++++++++++++++-------------
 1 file changed, 22 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/hy/hydrus/package.nix b/pkgs/by-name/hy/hydrus/package.nix
index cbf8219de217..4a63e2eab2b7 100644
--- a/pkgs/by-name/hy/hydrus/package.nix
+++ b/pkgs/by-name/hy/hydrus/package.nix
@@ -1,17 +1,19 @@
 {
   lib,
-  fetchFromGitHub,
-  miniupnpc,
-  ffmpeg,
-  enableSwftools ? false,
-  swftools,
   python3Packages,
+  fetchFromGitHub,
   qt6,
-  makeDesktopItem,
   copyDesktopItems,
+  makeDesktopItem,
+  writableTmpDirAsHomeHook,
+  swftools,
+  ffmpeg,
+  miniupnpc,
+
+  enableSwftools ? false,
 }:
 
-python3Packages.buildPythonPackage rec {
+python3Packages.buildPythonApplication rec {
   pname = "hydrus";
   version = "609";
   format = "other";
@@ -50,7 +52,7 @@ python3Packages.buildPythonPackage rec {
     })
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     beautifulsoup4
     cbor2
     chardet
@@ -82,10 +84,14 @@ python3Packages.buildPythonPackage rec {
     twisted
   ];
 
-  nativeCheckInputs = with python3Packages; [
-    mock
-    httmock
-  ];
+  nativeCheckInputs =
+    (with python3Packages; [
+      mock
+      httmock
+    ])
+    ++ [
+      writableTmpDirAsHomeHook
+    ];
 
   outputs = [
     "out"
@@ -131,7 +137,6 @@ python3Packages.buildPythonPackage rec {
     runHook preCheck
 
     export QT_QPA_PLATFORM=offscreen
-    export HOME=$(mktemp -d)
     $out/bin/hydrus-test
 
     runHook postCheck
@@ -148,11 +153,12 @@ python3Packages.buildPythonPackage rec {
     })
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Danbooru-like image tagging and searching system for the desktop";
-    license = licenses.wtfpl;
+    license = lib.licenses.wtfpl;
     homepage = "https://hydrusnetwork.github.io/hydrus/";
-    maintainers = with maintainers; [
+    changelog = "https://github.com/hydrusnetwork/hydrus/releases/tag/v${version}";
+    maintainers = with lib.maintainers; [
       dandellion
       evanjs
     ];
