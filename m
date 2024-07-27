From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.sopel: fix
Date: Sat, 27 Jul 2024 21:12:12 +0000
Message-ID: <330509.patch.33f43c502df0@nixpkgs.nixlore.dev>
In-Reply-To: <330509@nixpkgs.nixlore.dev>
References: <330509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330509/commits/33f43c502df06dc4b6ef3a0d0ff57f8d18a900f3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sopel/default.nix          | 55 ++++++++++---------
 1 file changed, 30 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/sopel/default.nix b/pkgs/development/python-modules/sopel/default.nix
index 54943d0cb625..853c2ae32cac 100644
--- a/pkgs/development/python-modules/sopel/default.nix
+++ b/pkgs/development/python-modules/sopel/default.nix
@@ -6,20 +6,21 @@
   geoip2,
   ipython,
   isPyPy,
+  setuptools,
   praw,
   pyenchant,
-  pygeoip,
   pytestCheckHook,
   pythonOlder,
   pytz,
   sqlalchemy,
   xmltodict,
+  importlib-metadata,
 }:
 
 buildPythonPackage rec {
   pname = "sopel";
   version = "8.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = isPyPy || pythonOlder "3.7";
 
@@ -28,43 +29,47 @@ buildPythonPackage rec {
     hash = "sha256-juLJp0Et5qMZwBZzw0e4tKg1cBYqAsH8KUzqNoIP70U=";
   };
 
-  patches = [
-    # https://github.com/sopel-irc/sopel/issues/2401
-    # https://github.com/sopel-irc/sopel/commit/596adc44330939519784389cbb927435305ef758.patch
-    # rewrite the patch because there are too many patches needed to apply the above patch.
-    ./python311-support.patch
-  ];
+  build-system = [ setuptools ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools~=66.1" "setuptools"
+  '';
 
-  propagatedBuildInputs = [
+  dependencies = [
     dnspython
     geoip2
     ipython
     praw
     pyenchant
-    pygeoip
     pytz
     sqlalchemy
     xmltodict
+    importlib-metadata
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  pythonRemoveDeps = [ "sopel-help" ];
 
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "praw>=4.0.0,<6.0.0" "praw" \
-      --replace "sqlalchemy<1.4" "sqlalchemy" \
-      --replace "xmltodict==0.12" "xmltodict>=0.12"
-  '';
+  pythonRelaxDeps = [ "sqlalchemy" ];
 
-  preCheck = ''
-    export TESTDIR=$(mktemp -d)
-    cp -R ./test $TESTDIR
-    pushd $TESTDIR
-  '';
+  nativeCheckInputs = [ pytestCheckHook ];
 
-  postCheck = ''
-    popd
-  '';
+  disabledTests = [
+    # requires network access
+    "test_example_exchange_cmd_0"
+    "test_example_exchange_cmd_1"
+    "test_example_duck_0"
+    "test_example_duck_1"
+    "test_example_suggest_0"
+    "test_example_suggest_1"
+    "test_example_suggest_2"
+    "test_example_tr2_0"
+    "test_example_tr2_1"
+    "test_example_tr2_2"
+    "test_example_title_command_0"
+    "test_example_wiktionary_0"
+    "test_example_wiktionary_ety_0"
+  ];
 
   pythonImportsCheck = [ "sopel" ];
 
