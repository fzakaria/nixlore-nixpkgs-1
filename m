From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdis: 6.1.0 -> 6.1.1
Date: Wed, 02 Oct 2024 19:16:08 +0000
Message-ID: <346002.patch.79bae6e2a37a@nixpkgs.nixlore.dev>
In-Reply-To: <346002@nixpkgs.nixlore.dev>
References: <346002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346002/commits/79bae6e2a37aca40007dd5c66526f206569655bb
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Including an additional patch to support Python 3.12.5, which is
the current default Python version in nixpkgs
---
 .../python-modules/xdis/default.nix           | 13 ++-
 .../xdis/test_nested_scopes.patch             | 97 +++++++++++++++++++
 2 files changed, 108 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/xdis/test_nested_scopes.patch

diff --git a/pkgs/development/python-modules/xdis/default.nix b/pkgs/development/python-modules/xdis/default.nix
index ebbad75f8408..96d8e5ec1f32 100644
--- a/pkgs/development/python-modules/xdis/default.nix
+++ b/pkgs/development/python-modules/xdis/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   click,
   fetchFromGitHub,
+  fetchpatch,
   pytestCheckHook,
   pythonOlder,
   six,
@@ -10,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "xdis";
-  version = "6.1.0";
+  version = "6.1.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -19,8 +20,16 @@ buildPythonPackage rec {
     owner = "rocky";
     repo = "python-xdis";
     rev = "refs/tags/${version}";
-    hash = "sha256-KgKTO99T2/be1sBs5rY3Oy7/Yl9WGgdG3hqqkZ7D7ZY=";
+    hash = "sha256-Fn1cyUPMrn1SEXl4sdQwJiNHaY+BbxBDz3nKZY965/0=";
   };
+  patches = [
+    (fetchpatch {
+      # 2.13.5 support, already committed to main, expected in 6.1.2
+      url = "https://github.com/rocky/python-xdis/commit/fcba74a7f64c5e2879ca0779ff10f38f9229e7da.patch";
+      hash = "sha256-D7eJ97g4G6pmYL/guq0Ndf8yKTVBD2gAuUCAKwvlYbE=";
+    })
+    ./test_nested_scopes.patch
+  ];
 
   propagatedBuildInputs = [
     click
diff --git a/pkgs/development/python-modules/xdis/test_nested_scopes.patch b/pkgs/development/python-modules/xdis/test_nested_scopes.patch
new file mode 100644
index 000000000000..34add7f9c360
--- /dev/null
+++ b/pkgs/development/python-modules/xdis/test_nested_scopes.patch
@@ -0,0 +1,97 @@
+commit 7f3dd6fb7ff92ad23b2e1bcc978eb6c63a28dcdb
+Author: Arnout Engelen <arnout@bzzt.net>
+Date:   Wed Oct 2 21:01:35 2024 +0200
+
+    Make test/decompyle/test_nested_scopes.py compile
+
+diff --git a/test/decompyle/test_nested_scopes.py b/test/decompyle/test_nested_scopes.py
+index 32646e1..5dc207e 100644
+--- a/test/decompyle/test_nested_scopes.py
++++ b/test/decompyle/test_nested_scopes.py
+@@ -22,7 +22,7 @@ def x0():
+ 
+ def x1():
+      def y1():
+-         print 'y-blurb =', blurb
++         print('y-blurb =', blurb)
+      y1()
+ 
+ def x2():
+@@ -33,41 +33,41 @@ def x2():
+ 
+ def x3a():
+     def y3a(x):
+-        print 'y-blurb =', blurb, flurb
++        print('y-blurb =', blurb, flurb)
+     print
+     blurb = 3
+     flurb = 7
+     y3a(1)
+-    print 'x3a-blurb =', blurb
++    print('x3a-blurb =', blurb)
+ 
+ def x3():
+     def y3(x):
+         def z():
+             blurb = 25
+-            print 'z-blurb =', blurb,
++            print('z-blurb =', blurb)
+         z()
+-        print 'y-blurb =', blurb,
++        print('y-blurb =', blurb)
+     print
+     blurb = 3
+     y3(1)
+-    print 'x3-blurb =', blurb
++    print('x3-blurb =', blurb)
+ 
+ def x3b():
+     def y3b(x):
+         def z():
+-            print 'z-blurb =', blurb,
++            print('z-blurb =', blurb)
+         blurb = 25
+         z()
+-        print 'y-blurb =', blurb,
++        print('y-blurb =', blurb)
+     print
+     blurb = 3
+     y3b(1)
+-    print 'x3-blurb =', blurb
++    print('x3-blurb =', blurb)
+ 
+ def x4():
+     def y4(x):
+         def z():
+-            print 'z-blurb =', blurb
++            print('z-blurb =', blurb)
+         z()
+     global blurb
+     blurb = 3
+@@ -75,15 +75,15 @@ def x4():
+ 
+ def x():
+     def y(x):
+-        print 'y-blurb =', blurb
++        print('y-blurb =', blurb)
+     blurb = 2
+     y(1)
+ 
+ 
+-def func_with_tuple_args6((a,b), (c,d)=(2,3), *args, **kwargs):
+-    def y(x):
+-        print 'y-a =', a
+-    print c
++#def func_with_tuple_args6((a,b), (c,d)=(2,3), *args, **kwargs):
++#    def y(x):
++#        print('y-a =', a)
++#    print c
+ 
+ def find(self, name):
+     # This is taken from 'What's new in Python 2.1' by amk
+@@ -92,4 +92,4 @@ def find(self, name):
+ x0(); x1(); x2();
+ x3(); x3a(); x3b();
+ x4(); x()
+-print 'blurb =', blurb
++print('blurb =', blurb)
