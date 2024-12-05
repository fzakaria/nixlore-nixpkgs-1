From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.import-expression: 2.1.0.post1 -> 2.2.1.post1
Date: Thu, 05 Dec 2024 09:54:53 +0000
Message-ID: <362026.patch.84653e6908a6@nixpkgs.nixlore.dev>
In-Reply-To: <362026@nixpkgs.nixlore.dev>
References: <362026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362026/commits/84653e6908a6537d82fe3661792281341f9f517f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/import-expression/default.nix           | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/import-expression/default.nix b/pkgs/development/python-modules/import-expression/default.nix
index 4bed24b4bdae..b7f9e0447007 100644
--- a/pkgs/development/python-modules/import-expression/default.nix
+++ b/pkgs/development/python-modules/import-expression/default.nix
@@ -5,12 +5,11 @@
   pytestCheckHook,
   pythonOlder,
   setuptools,
-  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "import-expression";
-  version = "2.1.0.post1";
+  version = "2.2.1.post1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -18,13 +17,11 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "import_expression";
     inherit version;
-    hash = "sha256-mclYGeuISXUDrOS1mhpVgDp1439KnHAwzHKIbRtdibQ=";
+    hash = "sha256-HIMb8mvvft82qXs0xoe5Yuer4GEWxm8A4U+aMhhiPU8=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [ typing-extensions ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   pytestFlagsArray = [ "tests.py" ];
