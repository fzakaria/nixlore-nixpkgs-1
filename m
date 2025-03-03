From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.anybadge: fix build, modernize
Date: Mon, 03 Mar 2025 00:45:02 +0000
Message-ID: <386526.patch.dfdd4230f240@nixpkgs.nixlore.dev>
In-Reply-To: <386526@nixpkgs.nixlore.dev>
References: <386526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386526/commits/dfdd4230f240dbb1c40f4c738d310c1c6a5ccfa8
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/anybadge/default.nix       | 27 +++++++++++++------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/anybadge/default.nix b/pkgs/development/python-modules/anybadge/default.nix
index dc7fffcf2582..4f4a22c047a2 100644
--- a/pkgs/development/python-modules/anybadge/default.nix
+++ b/pkgs/development/python-modules/anybadge/default.nix
@@ -2,34 +2,45 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   packaging,
   pytestCheckHook,
   pythonOlder,
   requests,
+  sh,
 }:
 
 buildPythonPackage rec {
   pname = "anybadge";
   version = "1.16.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "jongracecox";
-    repo = pname;
+    repo = "anybadge";
     tag = "v${version}";
     hash = "sha256-9qGmiIGzVdWHMyurMqTqEz+NKYlc/5zt6HPsssCH4Pk=";
   };
 
-  # setup.py reads its version from the TRAVIS_TAG environment variable
-  TRAVIS_TAG = "v${version}";
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail '=get_version(),' "='$version',"
+  '';
 
-  propagatedBuildInputs = [ packaging ];
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    packaging
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
     requests
+    sh
   ];
 
   disabledTests = [
@@ -44,11 +55,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "anybadge" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python tool for generating badges for your projects";
     homepage = "https://github.com/jongracecox/anybadge";
     changelog = "https://github.com/jongracecox/anybadge/releases/tag/${src.tag}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fabiangd ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fabiangd ];
   };
 }
