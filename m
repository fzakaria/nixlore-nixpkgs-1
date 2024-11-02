From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rich-argparse: 1.5.2 -> 1.6.0
Date: Sat, 02 Nov 2024 15:27:20 +0000
Message-ID: <353150.patch.6dff44868c48@nixpkgs.nixlore.dev>
In-Reply-To: <353150@nixpkgs.nixlore.dev>
References: <353150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353150/commits/6dff44868c482270fe4587911718df3d6ecc2fa7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hamdanal/rich-argparse/blob/v1.6.0/CHANGELOG.md
---
 .../development/python-modules/rich-argparse/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/rich-argparse/default.nix b/pkgs/development/python-modules/rich-argparse/default.nix
index 4f11691266b3..061394e5fc3f 100644
--- a/pkgs/development/python-modules/rich-argparse/default.nix
+++ b/pkgs/development/python-modules/rich-argparse/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "rich-argparse";
-  version = "1.5.2";
+  version = "1.6.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "hamdanal";
     repo = "rich-argparse";
     rev = "refs/tags/v${version}";
-    hash = "sha256-kHGNjVx3d+JSsN/BpNua2rGD5S5sBfJvh1NyqQnziBI=";
+    hash = "sha256-ae++npgZ8jZazwARwlPw73uhpQ8IT+7OekNl2vfu4Z0=";
   };
 
   build-system = [ hatchling ];
@@ -28,11 +28,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  disabledTests = [
-    # https://github.com/hamdanal/rich-argparse/issues/133
-    "test_help_preview_generation"
-  ];
-
   pythonImportsCheck = [ "rich_argparse" ];
 
   meta = with lib; {
