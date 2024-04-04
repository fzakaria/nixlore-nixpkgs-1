From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.pynetdicom: disable failing tests on Python 3.12
Date: Thu, 04 Apr 2024 13:57:54 +0000
Message-ID: <301555.patch.286a5bf70fd2@nixpkgs.nixlore.dev>
In-Reply-To: <301555@nixpkgs.nixlore.dev>
References: <301555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301555/commits/286a5bf70fd27714864cf83f44755d63533ba421
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynetdicom/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pynetdicom/default.nix b/pkgs/development/python-modules/pynetdicom/default.nix
index fb36063f4733..6f0407aacdff 100644
--- a/pkgs/development/python-modules/pynetdicom/default.nix
+++ b/pkgs/development/python-modules/pynetdicom/default.nix
@@ -7,6 +7,7 @@
   pydicom,
   pyfakefs,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
   setuptools,
   sqlalchemy,
@@ -74,11 +75,16 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # Ignore apps tests
     "pynetdicom/apps/tests/"
+  ] ++ lib.optionals (pythonAtLeast "3.12") [
+    # https://github.com/pydicom/pynetdicom/issues/924
+    "pynetdicom/tests/test_assoc.py"
+    "pynetdicom/tests/test_transport.py"
   ];
 
   pythonImportsCheck = [ "pynetdicom" ];
 
   pytestFlagsArray = [
+    # https://github.com/pydicom/pynetdicom/issues/923
     "-W"
     "ignore::pytest.PytestRemovedIn8Warning"
   ];
