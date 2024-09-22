From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.lockfile: Remove usage of nose
Date: Sun, 22 Sep 2024 17:15:58 +0000
Message-ID: <343765.patch.c9f961754b4d@nixpkgs.nixlore.dev>
In-Reply-To: <343765@nixpkgs.nixlore.dev>
References: <343765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343765/commits/c9f961754b4dd43819a1be25a4ed00f33983c6a2
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lockfile/default.nix       | 12 +++-----
 .../python-modules/lockfile/fix-tests.patch   | 28 +++++++++++++++++++
 2 files changed, 32 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/python-modules/lockfile/fix-tests.patch

diff --git a/pkgs/development/python-modules/lockfile/default.nix b/pkgs/development/python-modules/lockfile/default.nix
index 5423a1abb300..e941da384efa 100644
--- a/pkgs/development/python-modules/lockfile/default.nix
+++ b/pkgs/development/python-modules/lockfile/default.nix
@@ -4,7 +4,7 @@
   fetchPypi,
   setuptools,
   pbr,
-  nose,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -17,18 +17,14 @@ buildPythonPackage rec {
     sha256 = "6aed02de03cba24efabcd600b30540140634fc06cfa603822d508d5361e9f799";
   };
 
+  patches = [ ./fix-tests.patch ];
+
   build-system = [
     pbr
     setuptools
   ];
 
-  nativeCheckInputs = [ nose ];
-
-  checkPhase = ''
-    runHook preCheck
-    nosetests
-    runHook postcheck
-  '';
+  nativeCheckInputs = [ pytestCheckHook ];
 
   meta = with lib; {
     homepage = "https://launchpad.net/pylockfile";
diff --git a/pkgs/development/python-modules/lockfile/fix-tests.patch b/pkgs/development/python-modules/lockfile/fix-tests.patch
new file mode 100644
index 000000000000..882a7dc2af71
--- /dev/null
+++ b/pkgs/development/python-modules/lockfile/fix-tests.patch
@@ -0,0 +1,28 @@
+diff --git a/test/compliancetest.py b/test/compliancetest.py
+index bf4e59c..f55e258 100644
+--- a/test/compliancetest.py
++++ b/test/compliancetest.py
+@@ -6,18 +6,19 @@ import lockfile
+ 
+ 
+ class ComplianceTest(object):
+-    def __init__(self):
+-        self.saved_class = lockfile.LockFile
++    @classmethod
++    def setup_class(cls):
++        cls.saved_class = lockfile.LockFile
+ 
+     def _testfile(self):
+         """Return platform-appropriate file.  Helper for tests."""
+         import tempfile
+         return os.path.join(tempfile.gettempdir(), 'trash-%s' % os.getpid())
+ 
+-    def setup(self):
++    def setup_method(self):
+         lockfile.LockFile = self.class_to_test
+ 
+-    def teardown(self):
++    def teardown_method(self):
+         try:
+             tf = self._testfile()
+             if os.path.isdir(tf):
