From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.hcs-utils: fix build
Date: Tue, 26 Nov 2024 10:52:33 +0000
Message-ID: <359237.patch.186761aafae4@nixpkgs.nixlore.dev>
In-Reply-To: <359237@nixpkgs.nixlore.dev>
References: <359237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359237/commits/186761aafae442728e72824c36b8f75a1347f94e
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hcs-utils/default.nix      | 36 +++++++++----------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/hcs-utils/default.nix b/pkgs/development/python-modules/hcs-utils/default.nix
index 0a424e7424bd..203f98503f62 100644
--- a/pkgs/development/python-modules/hcs-utils/default.nix
+++ b/pkgs/development/python-modules/hcs-utils/default.nix
@@ -6,7 +6,8 @@
   pythonOlder,
   setuptools,
   six,
-  versioneer,
+  poetry-core,
+  fetchFromGitLab,
 }:
 
 buildPythonPackage rec {
@@ -16,33 +17,32 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.9";
 
-  src = fetchPypi {
-    pname = "hcs_utils";
-    inherit version;
-    hash = "sha256-a2xO+hdyJQjgIEcjtmDZLicyz2kzKRjtpEhge5yaa7M=";
+  src = fetchFromGitLab {
+    owner = "hcs";
+    repo = "hcs_utils";
+    rev = "77668de42895dedb6b4baddf4207f331776de897"; # No tags for 2.1
+    hash = "sha256-T0a2lYi3umRZQInEsxnLf5p6+IxkUmGJhgW8l2ESDd0=";
   };
 
-  postPatch = ''
-    # Remove vendorized versioneer.py
-    rm versioneer.py
-  '';
-
   build-system = [
     setuptools
-    versioneer
+    poetry-core
   ];
 
-  dependencies = [ six ];
+  dependencies = [
+    six
+  ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  disabledTests = [
+    "test_expand" # It depends on FHS
+  ];
 
-  disabledTests = [ "test_expand" ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
-  meta = with lib; {
+  meta = {
     description = "Library collecting some useful snippets";
     homepage = "https://gitlab.com/hcs/hcs_utils";
-    license = licenses.isc;
-    maintainers = with maintainers; [ lovek323 ];
-    platforms = platforms.unix;
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ lovek323 ];
   };
 }
