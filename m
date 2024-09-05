From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.blocksat-cli: 2.4.6 -> 2.4.7
Date: Thu, 05 Sep 2024 13:08:09 +0000
Message-ID: <339793.patch.d7a5ae0a6aa6@nixpkgs.nixlore.dev>
In-Reply-To: <339793@nixpkgs.nixlore.dev>
References: <339793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339793/commits/d7a5ae0a6aa6ada77f2ea47662ab3bc1a493af7f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Blockstream/satellite/compare/refs/tags/v2.4.6...v2.4.7

Changelog: https://github.com/Blockstream/satellite/releases/tag/v2.4.7
---
 .../python-modules/blocksat-cli/default.nix        | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/blocksat-cli/default.nix b/pkgs/development/python-modules/blocksat-cli/default.nix
index 1351b26698b8..fb1856f7a245 100644
--- a/pkgs/development/python-modules/blocksat-cli/default.nix
+++ b/pkgs/development/python-modules/blocksat-cli/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   pyasyncore,
   pysnmp,
+  pysnmplib,
   pytestCheckHook,
   python-gnupg,
   pythonAtLeast,
@@ -16,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "blocksat-cli";
-  version = "2.4.6";
+  version = "2.4.7";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -25,14 +26,17 @@ buildPythonPackage rec {
     owner = "Blockstream";
     repo = "satellite";
     rev = "refs/tags/v${version}";
-    hash = "sha256-1gz2lAS/AHeY54AaVXGeofLC68KjAP7POsIaBL3v2EY=";
+    hash = "sha256-OmIQUrUH3kWgf+v+9Hl2OgDdGPwb3guNY0+H64CWkeg=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  pythonRelaxDeps = [ "pyasyncore" ];
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     distro
     pysnmp
+    pysnmplib
     python-gnupg
     qrcode
     requests
@@ -50,10 +54,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Blockstream Satellite CLI";
-    mainProgram = "blocksat-cli";
     homepage = "https://github.com/Blockstream/satellite";
     changelog = "https://github.com/Blockstream/satellite/releases/tag/v${version}";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ prusnak ];
+    mainProgram = "blocksat-cli";
   };
 }
