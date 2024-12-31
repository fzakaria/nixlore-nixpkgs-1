From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pygithub3: refactor
Date: Tue, 31 Dec 2024 17:33:58 +0000
Message-ID: <369730.patch.c62ac197df55@nixpkgs.nixlore.dev>
In-Reply-To: <369730@nixpkgs.nixlore.dev>
References: <369730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369730/commits/c62ac197df55ed119b1d9b6b12bfe4202222d205
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/github3-py/default.nix     | 51 ++++++++-----------
 1 file changed, 22 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/github3-py/default.nix b/pkgs/development/python-modules/github3-py/default.nix
index 59535eb25a70..893508c56043 100644
--- a/pkgs/development/python-modules/github3-py/default.nix
+++ b/pkgs/development/python-modules/github3-py/default.nix
@@ -1,12 +1,12 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchPypi,
   requests,
   uritemplate,
   python-dateutil,
   pyjwt,
+  pytest-xdist,
   pytestCheckHook,
   betamax,
   betamax-matchers,
@@ -15,54 +15,47 @@
 }:
 
 buildPythonPackage rec {
-  pname = "github3.py";
+  pname = "github3-py";
   version = "4.0.1";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.6";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "github3.py";
+    inherit version;
     hash = "sha256-MNVxB2dT78OJ7cf5qu8zik/LJLVNiWjV85sTQvRd3TY=";
   };
 
-  nativeBuildInputs = [ hatchling ];
+  patches = [
+    (fetchpatch {
+      # disable tests with "AttributeError: 'MockHTTPResponse' object has no attribute 'close'", due to betamax
+      url = "https://github.com/sigmavirus24/github3.py/commit/9d6124c09b0997b5e83579549bcf22b3e901d7e5.patch";
+      hash = "sha256-8Z4vN7iKl/sOcEJptsH5jsqijZgvL6jS7kymZ8+m6bY=";
+    })
+  ];
+
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     pyjwt
     python-dateutil
     requests
     uritemplate
   ] ++ pyjwt.optional-dependencies.crypto;
 
+  pythonImportsCheck = [ "github3" ];
+
   nativeCheckInputs = [
+    pytest-xdist
     pytestCheckHook
     betamax
     betamax-matchers
   ];
 
-  patches = [
-    (fetchpatch {
-      # disable tests with "AttributeError: 'MockHTTPResponse' object has no attribute 'close'", due to betamax
-      url = "https://github.com/sigmavirus24/github3.py/commit/9d6124c09b0997b5e83579549bcf22b3e901d7e5.patch";
-      hash = "sha256-8Z4vN7iKl/sOcEJptsH5jsqijZgvL6jS7kymZ8+m6bY=";
-    })
-  ];
-
-  # Solves "__main__.py: error: unrecognized arguments: -nauto"
-  preCheck = ''
-    rm tox.ini
-  '';
-
-  disabledTests = [
-    # FileNotFoundError: [Errno 2] No such file or directory: 'tests/id_rsa.pub'
-    "test_delete_key"
-  ];
-
-  meta = with lib; {
+  meta = {
     homepage = "https://github3py.readthedocs.org/en/master/";
     description = "Wrapper for the GitHub API written in python";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ pSub ];
+    changelog = "https://github.com/sigmavirus24/github3.py/blob/${version}/docs/source/release-notes/${version}.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ pSub ];
   };
 }
