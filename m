From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python312Packages.pygount: 1.8.0 -> 2.0.0
Date: Wed, 14 May 2025 10:24:39 +0000
Message-ID: <406990.patch.36be15b19a65@nixpkgs.nixlore.dev>
In-Reply-To: <406990@nixpkgs.nixlore.dev>
References: <406990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406990/commits/36be15b19a65d7bde13fc2b5121b907c4f50d395
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/roskakori/pygount/compare/refs/tags/v1.8.0...refs/tags/v2.0.0

Changelog: https://github.com/roskakori/pygount/blob/refs/tags/v2.0.0/CHANGES.md
---
 .../python-modules/pygount/default.nix        | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pygount/default.nix b/pkgs/development/python-modules/pygount/default.nix
index f6d8cd3d55e2..e6cc42c4a6b9 100644
--- a/pkgs/development/python-modules/pygount/default.nix
+++ b/pkgs/development/python-modules/pygount/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  hatchling,
   chardet,
   gitpython,
   pygments,
@@ -12,28 +12,34 @@
 
 buildPythonPackage rec {
   pname = "pygount";
-  version = "1.8.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "roskakori";
     repo = "pygount";
     tag = "v${version}";
-    hash = "sha256-PFqcSnJoGL4bXFy3hu3Iurbb8QK1NqCDs8aJmMxP4Hc=";
+    hash = "sha256-l2Rq+4u6NwUIwMYWY/qfne7DrG0guv6hwnqVq5wszAo=";
   };
 
-  pythonRelaxDeps = [ "rich" ];
+  build-system = [
+    hatchling
+  ];
 
-  nativeBuildInputs = [ poetry-core ];
+  pythonRelaxDeps = [
+    "rich"
+  ];
 
-  propagatedBuildInputs = [
-    chardet
-    gitpython
+  dependencies = [
     pygments
+    chardet
     rich
+    gitpython
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   disabledTests = [
     # requires network access
@@ -43,12 +49,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pygount" ];
 
-  meta = with lib; {
+  meta = {
     description = "Count lines of code for hundreds of languages using pygments";
     mainProgram = "pygount";
     homepage = "https://github.com/roskakori/pygount";
     changelog = "https://github.com/roskakori/pygount/blob/${src.rev}/CHANGES.md";
-    license = with licenses; [ bsd3 ];
-    maintainers = with maintainers; [ nickcao ];
+    license = with lib.licenses; [ bsd3 ];
+    maintainers = with lib.maintainers; [ nickcao ];
   };
 }
