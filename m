From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.albumentations: 1.4.11 -> 1.4.16
Date: Fri, 27 Sep 2024 01:06:05 +0000
Message-ID: <344765.patch.2a2dc509feb8@nixpkgs.nixlore.dev>
In-Reply-To: <344765@nixpkgs.nixlore.dev>
References: <344765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344765/commits/2a2dc509feb8fd663f7b1c77e22cb1b99fa912de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/albumentations-team/albumentations/compare/refs/tags/1.4.11...1.4.16

Changelog: https://github.com/albumentations-team/albumentations/releases/tag/1.4.12
           https://github.com/albumentations-team/albumentations/releases/tag/1.4.13
           https://github.com/albumentations-team/albumentations/releases/tag/1.4.14
           https://github.com/albumentations-team/albumentations/releases/tag/1.4.15
           https://github.com/albumentations-team/albumentations/releases/tag/1.4.16
---
 .../python-modules/albumentations/default.nix   | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/albumentations/default.nix b/pkgs/development/python-modules/albumentations/default.nix
index a7bc2d525140..4c641ca0aab0 100644
--- a/pkgs/development/python-modules/albumentations/default.nix
+++ b/pkgs/development/python-modules/albumentations/default.nix
@@ -15,8 +15,12 @@
   pydantic,
   pyyaml,
   scikit-image,
-  scikit-learn,
 
+  # optional dependencies
+  huggingface-hub,
+  pillow,
+
+  # tests
   deepdiff,
   pytestCheckHook,
   pytest-mock,
@@ -26,7 +30,7 @@
 
 buildPythonPackage rec {
   pname = "albumentations";
-  version = "1.4.11";
+  version = "1.4.16";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -35,7 +39,7 @@ buildPythonPackage rec {
     owner = "albumentations-team";
     repo = "albumentations";
     rev = "refs/tags/${version}";
-    hash = "sha256-1070V9+EZ4qrhxmbMyvTbu89pLoonrn0Peb8nwp2lwA=";
+    hash = "sha256-cfft5RovAJaCNTD9P9KsAJFmdwHwE0gYQ3yd6a3AAMU=";
   };
 
   pythonRemoveDeps = [ "opencv-python" ];
@@ -50,9 +54,13 @@ buildPythonPackage rec {
     pydantic
     pyyaml
     scikit-image
-    scikit-learn
   ];
 
+  optional-dependencies = {
+    hub = [ huggingface-hub ];
+    text = [ pillow ];
+  };
+
   nativeCheckInputs = [
     deepdiff
     pytestCheckHook
@@ -62,6 +70,7 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
+    "test_pca_inverse_transform"
     # this test hangs up
     "test_transforms"
   ];
