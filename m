From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.hcs-utils: refactor
Date: Sat, 14 Sep 2024 11:43:19 +0000
Message-ID: <341815.patch.14bce1c19bd4@nixpkgs.nixlore.dev>
In-Reply-To: <341815@nixpkgs.nixlore.dev>
References: <341815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341815/commits/14bce1c19bd4098971e4ead45196ec499a1c3371
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix build (https://hydra.nixos.org/build/271830497)
---
 .../python-modules/hcs-utils/default.nix      | 35 +++++++++++--------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/hcs-utils/default.nix b/pkgs/development/python-modules/hcs-utils/default.nix
index a69622a440d4..646e6a636cce 100644
--- a/pkgs/development/python-modules/hcs-utils/default.nix
+++ b/pkgs/development/python-modules/hcs-utils/default.nix
@@ -2,38 +2,45 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
   six,
-  glibcLocales,
-  pytest,
+  versioneer,
 }:
 
 buildPythonPackage rec {
   pname = "hcs-utils";
   version = "2.0";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     pname = "hcs_utils";
     inherit version;
-    sha256 = "04xq69hrys8lf9kp8pva0c4aphjjfw412km7c32ydkwq0i59rhp2";
+    hash = "sha256-4sKcSgSYz+bFYKdOEQh3UsKrCANqX3RnchRpn2EyuBM=";
   };
 
-  LC_ALL = "en_US.UTF-8";
-
-  checkPhase = ''
-    # root does not has /root as home in sandbox
-    py.test -k 'not test_expand' hcs_utils/test
+  postPatch = ''
+    # Remove vendorized versioneer.py
+    rm versioneer.py
   '';
 
-  buildInputs = [
-    six
-    glibcLocales
+  build-system = [
+    setuptools
+    versioneer
   ];
-  nativeCheckInputs = [ pytest ];
+
+  dependencies = [ six ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTests = [ "test_expand" ];
 
   meta = with lib; {
     description = "Library collecting some useful snippets";
-    homepage = "https://pypi.python.org/pypi/hcs_utils/1.3";
+    homepage = "https://gitlab.com/hcs/hcs_utils";
     license = licenses.isc;
     maintainers = with maintainers; [ lovek323 ];
     platforms = platforms.unix;
