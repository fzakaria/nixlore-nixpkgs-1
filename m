From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python312Packages.pyorthanc: 1.19.0 -> 1.19.1
Date: Mon, 17 Feb 2025 09:41:40 +0000
Message-ID: <382788.patch.6412c1cc6ddf@nixpkgs.nixlore.dev>
In-Reply-To: <382788@nixpkgs.nixlore.dev>
References: <382788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382788/commits/6412c1cc6ddfacf62b8ac8e875fd718d64a70943
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gacou54/pyorthanc/compare/refs/tags/v1.19.0...v1.19.1

Changelog: https://github.com/gacou54/pyorthanc/releases/tag/v1.19.1
---
 .../python-modules/pyorthanc/default.nix      | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pyorthanc/default.nix b/pkgs/development/python-modules/pyorthanc/default.nix
index 09ef97b0b058..3e84ec6edf34 100644
--- a/pkgs/development/python-modules/pyorthanc/default.nix
+++ b/pkgs/development/python-modules/pyorthanc/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   poetry-core,
   httpx,
   pydicom,
@@ -10,20 +9,23 @@
 
 buildPythonPackage rec {
   pname = "pyorthanc";
-  version = "1.19.0";
-  disabled = pythonOlder "3.8";
+  version = "1.19.1";
 
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gacou54";
-    repo = pname;
+    repo = "pyorthanc";
     tag = "v${version}";
-    hash = "sha256-6//kmkurtaXRGvnYnk/kU2j9F6V1Aui6IEdl+3DHGH0=";
+    hash = "sha256-97i341NXb7QsgN0X808mtz1rSKYSP+SMoGJy43Tkwug=";
   };
 
   build-system = [ poetry-core ];
 
+  pythonRelaxDeps = [
+    "pydicom"
+  ];
+
   dependencies = [
     httpx
     pydicom
@@ -33,11 +35,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyorthanc" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python library that wraps the Orthanc REST API";
     homepage = "https://github.com/gacou54/pyorthanc";
-    changelog = "https://github.com/gacou54/pyorthanc/releases/tag/${src.tag}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ bcdarwin ];
+    changelog = "https://github.com/gacou54/pyorthanc/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
   };
 }
