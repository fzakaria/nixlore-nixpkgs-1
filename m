From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.docling-parse: 2.0.3 -> 3.1.2
Date: Thu, 28 Nov 2024 08:25:38 +0000
Message-ID: <359783.patch.2150d69a544c@nixpkgs.nixlore.dev>
In-Reply-To: <359783@nixpkgs.nixlore.dev>
References: <359783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359783/commits/2150d69a544c4b8bb0ae1f6602dfff212a1d2875
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docling-parse/default.nix   | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/docling-parse/default.nix b/pkgs/development/python-modules/docling-parse/default.nix
index 6273905c4207..ee8b4e8c7d13 100644
--- a/pkgs/development/python-modules/docling-parse/default.nix
+++ b/pkgs/development/python-modules/docling-parse/default.nix
@@ -7,26 +7,30 @@
   cxxopts,
   poetry-core,
   pybind11,
-  tabulate,
   zlib,
   nlohmann_json,
   utf8cpp,
   libjpeg,
   qpdf,
   loguru-cpp,
+  # python dependencies
+  tabulate,
+  pillow,
+  pydantic,
+  docling-core,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "docling-parse";
-  version = "2.0.3";
+  version = "3.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DS4SD";
     repo = "docling-parse";
     tag = "v${version}";
-    hash = "sha256-pZJ7lneg4ftAoWS5AOflkkKCwZGF4TJIuqDjq4W4VBw=";
+    hash = "sha256-SgVLk1kruUSjtzuo/5YFY4Keha8zMzovm/UeCtfGaNY=";
   };
 
   dontUseCmakeConfigure = true;
@@ -61,6 +65,14 @@ buildPythonPackage rec {
 
   dependencies = [
     tabulate
+    pillow
+    pydantic
+    docling-core
+  ];
+
+  pythonRelaxDeps = [
+    "pydantic"
+    "pillow"
   ];
 
   pythonImportsCheck = [
