From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python312Packages.gssapi: test with pytest, use pep517 builder
Date: Mon, 13 May 2024 16:28:23 +0000
Message-ID: <311409.patch.99e1d2c38a85@nixpkgs.nixlore.dev>
In-Reply-To: <311409@nixpkgs.nixlore.dev>
References: <311409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311409/commits/99e1d2c38a857eb2e282ea57844cd4087661e885
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gssapi/default.nix         | 49 ++++++++++---------
 1 file changed, 25 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/gssapi/default.nix b/pkgs/development/python-modules/gssapi/default.nix
index 4b08e8b46658..90d8b4810d43 100644
--- a/pkgs/development/python-modules/gssapi/default.nix
+++ b/pkgs/development/python-modules/gssapi/default.nix
@@ -3,21 +3,29 @@
 , buildPythonPackage
 , pythonOlder
 , fetchFromGitHub
-, six
-, decorator
-, nose
+
+# build-system
+, cython
 , krb5
+, setuptools
+
+# dependencies
+, decorator
+
+# native dependencies
 , GSS
+
+# tests
 , parameterized
-, cython
-, python
 , k5test
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "gssapi";
   version = "1.8.3";
-  format = "setuptools";
+  pyproject = true;
+
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
@@ -27,7 +35,6 @@ buildPythonPackage rec {
     hash = "sha256-H1JfdvxJvX5dmC9aTqIOkjAqFEL44KoUXEhoYj2uRY8=";
   };
 
-  # It's used to locate headers
   postPatch = ''
     substituteInPlace setup.py \
       --replace 'get_output(f"{kc} gssapi --prefix")' '"${lib.getDev krb5}"'
@@ -37,14 +44,14 @@ buildPythonPackage rec {
     GSSAPI_SUPPORT_DETECT = "false";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     cython
     krb5
+    setuptools
   ];
 
-  propagatedBuildInputs =  [
+  dependencies =  [
     decorator
-    six
   ];
 
   buildInputs = lib.optionals stdenv.isDarwin [
@@ -53,25 +60,19 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     k5test
-    nose
     parameterized
-    six
+    pytestCheckHook
   ];
 
-  doCheck = pythonOlder "3.8"  # `shouldbe` not available
-    && !stdenv.isDarwin;  # many failures on darwin
-
-  # skip tests which fail possibly due to be an upstream issue (see
-  # https://github.com/pythongssapi/python-gssapi/issues/220)
-  checkPhase = ''
-    # some tests don't respond to being disabled through nosetests -x
-    echo $'\ndel CredsTestCase.test_add_with_impersonate' >> gssapi/tests/test_high_level.py
-    echo $'\ndel TestBaseUtilities.test_acquire_creds_impersonate_name' >> gssapi/tests/test_raw.py
-    echo $'\ndel TestBaseUtilities.test_add_cred_impersonate_name' >> gssapi/tests/test_raw.py
+  preCheck = ''
+    mv gssapi/tests $TMPDIR/
+    pushd $TMPDIR
+  '';
 
-    export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
-    nosetests -e 'ext_test_\d.*'
+  postCheck = ''
+    popd
   '';
+
   pythonImportsCheck = [ "gssapi" ];
 
   meta = with lib; {
