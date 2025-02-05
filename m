From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 93/96] python313Packages.pysiaalarm: fix tests
Date: Wed, 05 Feb 2025 19:52:12 +0000
Message-ID: <379685.patch.ef3ead5d9095@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/ef3ead5d9095be43e869a5632e20ef807e38dd3f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysiaalarm/default.nix            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pysiaalarm/default.nix b/pkgs/development/python-modules/pysiaalarm/default.nix
index efeaf873820f..2bb3e6611a82 100644
--- a/pkgs/development/python-modules/pysiaalarm/default.nix
+++ b/pkgs/development/python-modules/pysiaalarm/default.nix
@@ -8,14 +8,15 @@
   setuptools-scm,
   pytest-asyncio,
   pytest-cases,
-  pytest7CheckHook,
+  pytest-cov-stub,
+  pytestCheckHook,
   pytz,
 }:
 
 buildPythonPackage rec {
   pname = "pysiaalarm";
   version = "3.1.1";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -27,11 +28,9 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace setup.cfg \
       --replace "==" ">="
-    substituteInPlace pytest.ini \
-      --replace "--cov pysiaalarm --cov-report term-missing" ""
   '';
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
   propagatedBuildInputs = [
     dataclasses-json
@@ -42,7 +41,8 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytest-asyncio
     pytest-cases
-    pytest7CheckHook
+    pytest-cov-stub
+    pytestCheckHook
   ];
 
   pythonImportsCheck = [
