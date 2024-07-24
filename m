From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] python312Packages.launchpadlib: modernize
Date: Wed, 24 Jul 2024 14:34:01 +0000
Message-ID: <329667.patch.33019e7ea94a@nixpkgs.nixlore.dev>
In-Reply-To: <329667@nixpkgs.nixlore.dev>
References: <329667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329667/commits/33019e7ea94a6781d717c09e2b82ad0a13161ced
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/launchpadlib/default.nix   | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/launchpadlib/default.nix b/pkgs/development/python-modules/launchpadlib/default.nix
index 797c3a399a73..da58622e2684 100644
--- a/pkgs/development/python-modules/launchpadlib/default.nix
+++ b/pkgs/development/python-modules/launchpadlib/default.nix
@@ -2,47 +2,43 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  isPy3k,
   httplib2,
-  keyring_24,
   lazr-restfulclient,
   lazr-uri,
   setuptools,
   six,
   testresources,
-  wadllib,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "launchpadlib";
   version = "2.0.0";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-XUqQlekXc6dWXUwVlZSuMOynkv1fm4ne1FnXEUhKlss=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     httplib2
-    keyring_24
     lazr-restfulclient
     lazr-uri
-    setuptools
     six
-    testresources
-    wadllib
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    testresources
+  ];
 
   preCheck = ''
     export HOME=$TMPDIR
   '';
 
-  doCheck = isPy3k;
-
   pythonImportsCheck = [
     "launchpadlib"
     "launchpadlib.apps"
