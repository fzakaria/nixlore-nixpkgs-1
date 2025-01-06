From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.glymur: 0.13.4 -> 0.13.6
Date: Mon, 06 Jan 2025 14:40:11 +0000
Message-ID: <371461.patch.7ccd7de3912d@nixpkgs.nixlore.dev>
In-Reply-To: <371461@nixpkgs.nixlore.dev>
References: <371461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371461/commits/7ccd7de3912d681b0c289159b4fa5d05d1d6c8b8
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/glymur/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/glymur/default.nix b/pkgs/development/python-modules/glymur/default.nix
index aa8571601709..2ceb9505140c 100644
--- a/pkgs/development/python-modules/glymur/default.nix
+++ b/pkgs/development/python-modules/glymur/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "glymur";
-  version = "0.13.4";
+  version = "0.13.6";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "quintusdias";
     repo = "glymur";
     tag = "v${version}";
-    hash = "sha256-RzRZuSNvlUrB+J93a1ob7dDMacZB082JwVHQ9Fce2JA=";
+    hash = "sha256-tIvDhlFPpDxC3CgBDT0RN9MM8ycY+J1hjcLXzx14Zhs=";
   };
 
   patches = [
@@ -66,6 +66,12 @@ buildPythonPackage rec {
     "tests/test_config.py"
   ];
 
+  disabledTests = [
+    # fails with Numpy 2.x due to formatting differences
+    # https://github.com/quintusdias/glymur/pull/675
+    "test_exif_uuid"
+  ];
+
   pythonImportsCheck = [ "glymur" ];
 
   meta = {
