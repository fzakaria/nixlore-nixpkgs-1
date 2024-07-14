From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fabulous: add assertions patch for python 3.12
Date: Sun, 14 Jul 2024 20:14:29 +0000
Message-ID: <327200.patch.bd46cc968db7@nixpkgs.nixlore.dev>
In-Reply-To: <327200@nixpkgs.nixlore.dev>
References: <327200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327200/commits/bd46cc968db7024c00b19c1215dd57991887568f
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fabulous/assert.patch      | 54 +++++++++++++++++++
 .../python-modules/fabulous/default.nix       |  5 +-
 2 files changed, 58 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/fabulous/assert.patch

diff --git a/pkgs/development/python-modules/fabulous/assert.patch b/pkgs/development/python-modules/fabulous/assert.patch
new file mode 100644
index 000000000000..8a1da594cde7
--- /dev/null
+++ b/pkgs/development/python-modules/fabulous/assert.patch
@@ -0,0 +1,54 @@
+diff --git a/tests/casts_test.py b/tests/casts_test.py
+index 8146e94..b8c6674 100755
+--- a/tests/casts_test.py
++++ b/tests/casts_test.py
+@@ -21,15 +21,15 @@ from fabulous import casts
+ class TestControl(unittest.TestCase):
+ 
+     def test_casts_yes_no(self):
+-        self.failUnlessEqual(casts.yes_no('y'), True)
+-        self.failUnlessEqual(casts.yes_no('n'), False)
+-        self.failUnlessEqual(casts.yes_no('Yes'), True)
+-        self.failUnlessEqual(casts.yes_no('nO'), False)
+-        self.failUnlessRaises(ValueError, casts.yes_no, 'spam')
++        self.assertEqual(casts.yes_no('y'), True)
++        self.assertEqual(casts.yes_no('n'), False)
++        self.assertEqual(casts.yes_no('Yes'), True)
++        self.assertEqual(casts.yes_no('nO'), False)
++        self.assertRaises(ValueError, casts.yes_no, 'spam')
+         
+     def test_casts_file(self):
+-        self.failUnlessEqual( type(casts.file(__file__)), type(open(__file__)) )
+-        self.failUnlessRaises(ValueError, casts.file, '')
++        self.assertEqual( type(casts.file(__file__)), type(open(__file__)) )
++        self.assertRaises(ValueError, casts.file, '')
+         
+ 
+ if __name__ == '__main__':
+diff --git a/tests/rlcomplete_test.py b/tests/rlcomplete_test.py
+index 4f19b1d..c665a9f 100755
+--- a/tests/rlcomplete_test.py
++++ b/tests/rlcomplete_test.py
+@@ -21,16 +21,16 @@ class TestControl(unittest.TestCase):
+ 
+     def test_ListCompleter(self):
+         c = rlcomplete.ListCompleter(['foo','bar','baz'], True)
+-        self.failUnlessEqual(c.completelist('a'), [])
+-        self.failUnlessEqual(c.completelist('B'), ['bar','baz'])
+-        self.failUnlessEqual(c.completelist('f'), ['foo'])
++        self.assertEqual(c.completelist('a'), [])
++        self.assertEqual(c.completelist('B'), ['bar','baz'])
++        self.assertEqual(c.completelist('f'), ['foo'])
+         c = rlcomplete.ListCompleter(['foo','bar','baz'], False)
+-        self.failUnlessEqual(c.completelist('B'), [])
+-        self.failUnlessEqual(c.completelist('b'), ['bar','baz'])
++        self.assertEqual(c.completelist('B'), [])
++        self.assertEqual(c.completelist('b'), ['bar','baz'])
+ 
+     def test_PathCompleter(self):
+         #c = rlcomplete.PathCompleter()
+-        #self.failUnlessEqual(c.completelist('m'), ['manual/'])
++        #self.assertEqual(c.completelist('m'), ['manual/'])
+         pass
+         
+ if __name__ == '__main__':
diff --git a/pkgs/development/python-modules/fabulous/default.nix b/pkgs/development/python-modules/fabulous/default.nix
index 075f01ee6406..6a7b87f2150d 100644
--- a/pkgs/development/python-modules/fabulous/default.nix
+++ b/pkgs/development/python-modules/fabulous/default.nix
@@ -18,7 +18,10 @@ buildPythonPackage rec {
     hash = "sha256-hchlxuB5QP+VxCx+QZ2739/mR5SQmYyE+9kXLKJ2ij4=";
   };
 
-  patches = [ ./relative_import.patch ];
+  patches = [
+    ./relative_import.patch
+    ./assert.patch
+  ];
 
   propagatedBuildInputs = [ pillow ];
 
