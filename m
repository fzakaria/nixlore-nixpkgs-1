From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fixup! python312Packages.python-multipart: 0.0.12 -> 0.0.17
Date: Mon, 11 Nov 2024 23:34:22 +0000
Message-ID: <355304.patch.22ab04ce6b1c@nixpkgs.nixlore.dev>
In-Reply-To: <355304@nixpkgs.nixlore.dev>
References: <355304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355304/commits/22ab04ce6b1c03a4a578c6836cceaaf26c5d1153
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-multipart/default.nix              | 22 +++++++++----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/python-multipart/default.nix b/pkgs/development/python-modules/python-multipart/default.nix
index bc02c30eeb9d..2fef7a320657 100644
--- a/pkgs/development/python-modules/python-multipart/default.nix
+++ b/pkgs/development/python-modules/python-multipart/default.nix
@@ -1,12 +1,11 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   hatchling,
   pytestCheckHook,
   mock,
   pyyaml,
-  six,
 
   # for passthru.tests
   asgi-csrf,
@@ -21,17 +20,16 @@ buildPythonPackage rec {
   version = "0.0.17";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "python_multipart";
-    inherit version;
-    hash = "sha256-QTMNgxyubi8ikCcE6tKCbqA40EGVMOrf8+qAF1rsVTg=";
+  src = fetchFromGitHub {
+    owner = "Kludex";
+    repo = "python-multipart";
+    rev = "refs/tags/${version}";
+    hash = "sha256-WtP2lPrBMRYjkae+/cMz+lN0Yf0uk2LL7RYjdOwQcXU=";
   };
 
-  nativeBuildInputs = [ hatchling ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [ six ];
-
-  pythonImportsCheck = [ "multipart" ];
+  pythonImportsCheck = [ "python_multipart" ];
 
   nativeCheckInputs = [
     pytestCheckHook
@@ -50,9 +48,9 @@ buildPythonPackage rec {
   };
 
   meta = with lib; {
-    changelog = "https://github.com/Kludex/python-multipart/releases/tag/${version}";
+    changelog = "https://github.com/Kludex/python-multipart/blob/${src.rev}/CHANGELOG.md";
     description = "Streaming multipart parser for Python";
-    homepage = "https://github.com/andrew-d/python-multipart";
+    homepage = "https://github.com/Kludex/python-multipart";
     license = licenses.asl20;
     maintainers = with maintainers; [ ris ];
   };
