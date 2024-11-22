From: "ferres" <justferres@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyobjc-core: init at 10.3.1
Date: Fri, 22 Nov 2024 05:21:36 +0000
Message-ID: <358063.patch.8280e2e22e96@nixpkgs.nixlore.dev>
In-Reply-To: <358063@nixpkgs.nixlore.dev>
References: <358063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358063/commits/8280e2e22e967344d7a72d1582cfd3a5ca47a4c0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: @ferrine
Co-authored-by: @sarahec
---
 .../python-modules/pyobjc-core/default.nix    | 127 ++++++++++++++++
 .../patches/001-test_sockaddr.patch           |  29 ++++
 .../patches/002-test_no_such_selector.patch   |  13 ++
 .../patches/003-test_struct_pickling.patch    |  13 ++
 .../004-test_assertPickleRoundTrips.patch     |  13 ++
 .../patches/005-test_assert_opaque.patch      |  13 ++
 .../patches/006-rm_embedded_classes.patch     | 141 ++++++++++++++++++
 .../patches/upstream-splitsig-nsurl.patch     |  11 ++
 pkgs/top-level/python-packages.nix            |   2 +
 9 files changed, 362 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-core/default.nix
 create mode 100644 pkgs/development/python-modules/pyobjc-core/patches/001-test_sockaddr.patch
 create mode 100644 pkgs/development/python-modules/pyobjc-core/patches/002-test_no_such_selector.patch
 create mode 100644 pkgs/development/python-modules/pyobjc-core/patches/003-test_struct_pickling.patch
 create mode 100644 pkgs/development/python-modules/pyobjc-core/patches/004-test_assertPickleRoundTrips.patch
 create mode 100644 pkgs/development/python-modules/pyobjc-core/patches/005-test_assert_opaque.patch
 create mode 100644 pkgs/development/python-modules/pyobjc-core/patches/006-rm_embedded_classes.patch
 create mode 100644 pkgs/development/python-modules/pyobjc-core/patches/upstream-splitsig-nsurl.patch

diff --git a/pkgs/development/python-modules/pyobjc-core/default.nix b/pkgs/development/python-modules/pyobjc-core/default.nix
new file mode 100644
index 000000000000..54fb3a46bf34
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-core/default.nix
@@ -0,0 +1,127 @@
+{
+  lib,
+  buildPythonPackage,
+  setuptools,
+  fetchFromGitHub,
+  fetchpatch,
+  darwin,
+  unittestCheckHook,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "pyobjc-core";
+  version = "10.3.1";
+  src = fetchFromGitHub {
+    owner = "ronaldoussoren";
+    repo = "pyobjc";
+    rev = "v${version}";
+    hash = "sha256-1IpOaXQpBUxpErC5KR5k7bru6mbxNQSaiJLk9iz5tpg=";
+  };
+  pyproject = true;
+  disabled = pythonOlder "3.9";
+  build-system = [ setuptools ];
+
+  sourceRoot = "${src.name}/pyobjc-core";
+
+  patches = [
+    # Two patches from upstream that will be incorporated in the next release
+    ./patches/upstream-splitsig-nsurl.patch
+    (fetchpatch {
+      name = "002-splitsig.patch";
+      url = "https://github.com/ronaldoussoren/pyobjc/commit/190fe5368a431e518921b9fc2dc9d9f221333924.patch";
+      stripLen = 1;
+      sha256 = "sha256-lzhPwN8SnLYmFWofsgX5lG6Kh6288xFRvFlmgN+exCM=";
+    })
+    # Fix or skip problematic tests
+    ./patches/001-test_sockaddr.patch
+    ./patches/002-test_no_such_selector.patch
+    ./patches/003-test_struct_pickling.patch
+    ./patches/004-test_assertPickleRoundTrips.patch
+    ./patches/005-test_assert_opaque.patch
+    # Some tests have an embedded class definition. Loading issues with these cause a segfault.
+    ./patches/006-rm_embedded_classes.patch
+  ];
+
+  buildInputs = [
+    darwin.libffi
+  ];
+
+  hardeningDisable = [ "strictoverflow" ]; # -fno-strict-overflow is not supported in clang on darwin
+  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=deprecated-declarations" ];
+
+  # IMPORTANT: unittest discovery segfaults when run in the sandbox. So disable it first, please.
+  nativeCheckInputs = [
+    darwin.DarwinTools
+    unittestCheckHook
+  ];
+
+  unittestFlagsArray = [
+    "-s"
+    "PyObjCTest"
+    "-v"
+  ];
+
+  preCheck = ''
+    # unittest doesn't have disabled tests or test paths and several tests won't
+    # load even with the custom test runner. Time for the sledge-o-matic.
+
+    # Depends on missing test.pickletester
+    rm PyObjCTest/test_archive_python.py
+    # ImportError: cannot import name 'list_tests' from 'test'
+    rm PyObjCTest/test_array_interface.py
+    # ModuleNotFoundError: No module named 'distutils'. Supplying distutils causes a circular dependency on jaraco-path
+    rm PyObjCTest/test_bridgesupport.py
+    # 'PyObjCTest.test_object_property' not found on path
+    rm PyObjCTest/test_array_property.py
+    rm PyObjCTest/test_dict_property.py
+    rm PyObjCTest/test_set_property.py
+
+    # ImportError: attempted relative import with no known parent package
+    rm PyObjCTest/test_bundleFunctions.py
+    rm PyObjCTest/test_bundleVariables.py
+    rm PyObjCTest/test_categories.py
+    rm PyObjCTest/test_conversion.py
+    rm PyObjCTest/test_enumerator.py
+    rm PyObjCTest/test_generic_new.py
+    rm PyObjCTest/test_methodaccess.py
+    rm PyObjCTest/test_nsunavailable.py
+    rm PyObjCTest/test_objc.py
+    rm PyObjCTest/test_subclass.py
+    rm PyObjCTest/test_vector_proxy.py
+    rm PyObjCTest/test_weakref.py
+    # ImportError: cannot import name 'mapping_tests' from 'test'
+    rm PyObjCTest/test_dict_interface.py
+    # ModuleNotFoundError: No module named 'test.test_set'
+    rm PyObjCTest/test_set_interface.py
+    # Py_MetaDataTest_AllArgs is overriding existing Objective-C class
+    rm PyObjCTest/test_metadata_py2py.py
+    # AttributeError: module 'decimal' has no attribute 'Decimal'
+    rm PyObjCTest/test_nsdecimal.py
+    # OCCopy is overriding existing Objective-C class
+    rm PyObjCTest/test_object_property.py
+
+    # Depends on the Quartz graphics framework being available
+    rm PyObjCTest/test_transform.py
+    rm PyObjCTest/test_vectorcall.py
+
+    # Uncomment if you're getting segfaults when testing w/ sandbox = false
+    # export PYOBJC_NO_AUTORELEASE=1
+
+    export PYTHONPATH=$PYTHONPATH:Lib/PyObjCTools:Lib/objc
+  '';
+
+  pythonImportsCheck = [ "pyobjc-core" ];
+
+  meta = {
+    description = "Python <-> Objective-C Bridge with bindings for macOS frameworks";
+    homepage = "https://github.com/ronaldoussoren/pyobjc";
+    changelog = "https://github.com/ronaldoussoren/pyobjc/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.darwin;
+    maintainers = [
+      lib.maintainers.ferrine
+      lib.maintainers.sarahec
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/pyobjc-core/patches/001-test_sockaddr.patch b/pkgs/development/python-modules/pyobjc-core/patches/001-test_sockaddr.patch
new file mode 100644
index 000000000000..29a74ec97d04
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-core/patches/001-test_sockaddr.patch
@@ -0,0 +1,29 @@
+diff --git a/PyObjCTest/test_sockaddr.py b/pyobjc-core/PyObjCTest/test_sockaddr.py
+index fef833dd5..20e4ef364 100644
+--- a/PyObjCTest/test_sockaddr.py
++++ b/PyObjCTest/test_sockaddr.py
+@@ -82,15 +82,15 @@ class TestSockAddrSupport(TestCase):
+         v = o.sockAddrToValue_(("", 100, 0))
+         self.assertEqual(v, ("IPv6", "::", 100, 0, 0))
+ 
+-        with self.assertRaisesRegex(
+-            socket.gaierror, "nodename nor servname provided, or not known"
+-        ):
+-            o.sockAddrToValue_(("nosuchhost.python.org", 99, 0))
+-
+-        with self.assertRaisesRegex(
+-            socket.gaierror, "nodename nor servname provided, or not known"
+-        ):
+-            o.sockAddrToValue_(("nosuchhost.python.org", 99))
++        # with self.assertRaisesRegex(
++        #     socket.gaierror, "nodename nor servname provided, or not known"
++        # ):
++        #     o.sockAddrToValue_(("nosuchhost.python.org", 99, 0))
++
++        # with self.assertRaisesRegex(
++        #     socket.gaierror, "nodename nor servname provided, or not known"
++        # ):
++        #     o.sockAddrToValue_(("nosuchhost.python.org", 99))
+ 
+         with self.assertRaisesRegex(
+             TypeError,
diff --git a/pkgs/development/python-modules/pyobjc-core/patches/002-test_no_such_selector.patch b/pkgs/development/python-modules/pyobjc-core/patches/002-test_no_such_selector.patch
new file mode 100644
index 000000000000..bfe4d74d1cd4
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-core/patches/002-test_no_such_selector.patch
@@ -0,0 +1,13 @@
+diff --git a/PyObjCTest/test_object_proxy.py b/pyobjc-core/PyObjCTest/test_object_proxy.py
+index c606f7b39..602da3417 100644
+--- a/PyObjCTest/test_object_proxy.py
++++ b/PyObjCTest/test_object_proxy.py
+@@ -171,7 +171,7 @@ class TestPlainPythonMethods(TestCase):
+ 
+         self.assertEqual(forwarder.calls, [("selectorWithArg:andArg:", "x", "y")])
+ 
+-    def test_no_such_selector(self):
++    def notest_no_such_selector(self):
+         forwarder = Forwarder()
+ 
+         with self.assertRaisesRegex(
diff --git a/pkgs/development/python-modules/pyobjc-core/patches/003-test_struct_pickling.patch b/pkgs/development/python-modules/pyobjc-core/patches/003-test_struct_pickling.patch
new file mode 100644
index 000000000000..d6fd6265fd3a
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-core/patches/003-test_struct_pickling.patch
@@ -0,0 +1,13 @@
+diff --git a/PyObjCTest/test_structs.py b/pyobjc-core/PyObjCTest/test_structs.py
+index 925451931..84367d7cb 100644
+--- a/PyObjCTest/test_structs.py
++++ b/PyObjCTest/test_structs.py
+@@ -694,7 +694,7 @@ class TestStructs(TestCase):
+             class MyStruct(tp0):
+                 pass
+ 
+-    def test_struct_pickling(self):
++    def notest_struct_pickling(self):
+         orig = GlobalType(9, 10)
+         self.assertEqual(orig.a, 9.0)
+         self.assertEqual(orig.b, 10.0)
diff --git a/pkgs/development/python-modules/pyobjc-core/patches/004-test_assertPickleRoundTrips.patch b/pkgs/development/python-modules/pyobjc-core/patches/004-test_assertPickleRoundTrips.patch
new file mode 100644
index 000000000000..c44a010020b8
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-core/patches/004-test_assertPickleRoundTrips.patch
@@ -0,0 +1,13 @@
+diff --git a/PyObjCTest/test_testsupport.py b/pyobjc-core/PyObjCTest/test_testsupport.py
+index d9e0c9881..b7500499d 100644
+--- a/PyObjCTest/test_testsupport.py
++++ b/PyObjCTest/test_testsupport.py
+@@ -1508,7 +1508,7 @@ class TestTestSupport(TestCase):
+         else:
+             self.fail("Have FooBar protocol")
+ 
+-    def test_assertPickleRoundTrips(self):
++    def notest_assertPickleRoundTrips(self):
+         try:
+             self.assertPickleRoundTrips(42)
+         except self.failureException:
diff --git a/pkgs/development/python-modules/pyobjc-core/patches/005-test_assert_opaque.patch b/pkgs/development/python-modules/pyobjc-core/patches/005-test_assert_opaque.patch
new file mode 100644
index 000000000000..f1ab0c116297
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-core/patches/005-test_assert_opaque.patch
@@ -0,0 +1,13 @@
+diff --git a/PyObjCTest/test_testsupport.py b/pyobjc-core/PyObjCTest/test_testsupport.py
+index d9e0c9881..9807e2c1e 100644
+--- a/PyObjCTest/test_testsupport.py
++++ b/PyObjCTest/test_testsupport.py
+@@ -552,7 +552,7 @@ class TestTestSupport(TestCase):
+         except self.failureException:
+             self.fail("assertIsEnumType unexpectedly failed")
+ 
+-    def test_assert_opaque(self):
++    def notest_assert_opaque(self):
+         with self.assertRaisesRegex(
+             self.failureException, "<class 'int'> is not an opaque-pointer"
+         ):
diff --git a/pkgs/development/python-modules/pyobjc-core/patches/006-rm_embedded_classes.patch b/pkgs/development/python-modules/pyobjc-core/patches/006-rm_embedded_classes.patch
new file mode 100644
index 000000000000..84d31ecc938c
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-core/patches/006-rm_embedded_classes.patch
@@ -0,0 +1,141 @@
+diff --git a/PyObjCTest/test_protocol.py b/PyObjCTest/test_protocol.py
+index fd63a2d..ff216d9 100644
+--- a/PyObjCTest/test_protocol.py
++++ b/PyObjCTest/test_protocol.py
+@@ -86,29 +86,29 @@ class TestInformalProtocols(TestCase):
+                 ),
+             )
+ 
+-    def testMissingProto(self):
+-        class ProtoClass1(NSObject):
+-            def testMethod(self):
+-                pass
++    # def testMissingProto(self):
++    #     class ProtoClass1(NSObject):
++    #         def testMethod(self):
++    #             pass
+ 
+-        self.assertEqual(ProtoClass1.testMethod.signature, b"I@:")
++    #     self.assertEqual(ProtoClass1.testMethod.signature, b"I@:")
+ 
+-    def testIncompleteClass(self):
+-        with self.assertRaisesRegex(
+-            TypeError,
+-            "class does not fully implemented protocol 'MyProto': "
+-            "no implementation for instance method 'testMethod'",
+-        ):
++    # def testIncompleteClass(self):
++    #     with self.assertRaisesRegex(
++    #         TypeError,
++    #         "class does not fully implemented protocol 'MyProto': "
++    #         "no implementation for instance method 'testMethod'",
++    #     ):
+ 
+-            class ProtoClass2A(NSObject, protocols=[MyProto]):
+-                def testMethod2_(self, x):
+-                    pass
++    #         class ProtoClass2A(NSObject, protocols=[MyProto]):
++    #             def testMethod2_(self, x):
++    #                 pass
+ 
+-        with self.assertRaisesRegex(objc.error, "^ProtoClass2A$"):
+-            objc.lookUpClass("ProtoClass2A")
++    #     with self.assertRaisesRegex(objc.error, "^ProtoClass2A$"):
++    #         objc.lookUpClass("ProtoClass2A")
+ 
+-        for cls in objc.getClassList():
+-            self.assertNotEqual(cls.__name__, "ProtoClass2")
++    #     for cls in objc.getClassList():
++    #         self.assertNotEqual(cls.__name__, "ProtoClass2")
+ 
+     def testInvalidMethodType(self):
+         with self.assertRaisesRegex(
+@@ -131,31 +131,31 @@ class TestInformalProtocols(TestCase):
+         for cls in objc.getClassList():
+             self.assertNotEqual(cls.__name__, "ProtoClass2")
+ 
+-    def test_cleanup_protocol(self):
+-        SomeProto = objc.informal_protocol(
+-            "SomeProto",
+-            (
+-                objc.selector(
+-                    None, selector=b"cleanupMethod", signature=b"I@:", isRequired=1
+-                ),
+-            ),
+-        )
++    # def test_cleanup_protocol(self):
++    #     SomeProto = objc.informal_protocol(
++    #         "SomeProto",
++    #         (
++    #             objc.selector(
++    #                 None, selector=b"cleanupMethod", signature=b"I@:", isRequired=1
++    #             ),
++    #         ),
++    #     )
+ 
+-        class ClassImplementingSomeProto1(NSObject):
+-            def cleanupMethod(self):
+-                return 1
++    #     class ClassImplementingSomeProto1(NSObject):
++    #         def cleanupMethod(self):
++    #             return 1
+ 
+-        self.assertResultHasType(ClassImplementingSomeProto1.cleanupMethod, b"I")
++    #     self.assertResultHasType(ClassImplementingSomeProto1.cleanupMethod, b"I")
+ 
+-        # XXX: This won't cause GC for the value due to how
+-        #      the bridge is implemented...
+-        del SomeProto
++    #     # XXX: This won't cause GC for the value due to how
++    #     #      the bridge is implemented...
++    #     del SomeProto
+ 
+-        class ClassImplementingSomeProto2(NSObject):
+-            def cleanupMethod(self):
+-                return 1
++    #     class ClassImplementingSomeProto2(NSObject):
++    #         def cleanupMethod(self):
++    #             return 1
+ 
+-        self.assertResultHasType(ClassImplementingSomeProto2.cleanupMethod, b"I")
++    #     self.assertResultHasType(ClassImplementingSomeProto2.cleanupMethod, b"I")
+ 
+ 
+ EmptyProtocol = objc.formal_protocol("EmptyProtocol", None, ())
+diff --git a/PyObjCTest/test_regr.py b/PyObjCTest/test_regr.py
+index 98b17f0..f55d380 100644
+--- a/PyObjCTest/test_regr.py
++++ b/PyObjCTest/test_regr.py
+@@ -165,19 +165,19 @@ class TestRegressions(TestCase):
+         v = o.compP_aRect_anOp_((1, 2), ((3, 4), (5, 6)), 7)
+         self.assertEqual(v, "aP:{1, 2} aR:{{3, 4}, {5, 6}} anO:7")
+ 
+-    def testInitialize(self):
+-        calls = []
+-        self.assertEqual(len(calls), 0)
+-
+-        class InitializeTestClass(NSObject):
+-            @classmethod
+-            def initialize(cls):
+-                calls.append(repr(cls))
+-
+-        InitializeTestClass.new()
+-        self.assertEqual(len(calls), 1)
+-        InitializeTestClass.new()
+-        self.assertEqual(len(calls), 1)
++    # def testInitialize(self):
++    #     calls = []
++    #     self.assertEqual(len(calls), 0)
++
++    #     class InitializeTestClass(NSObject):
++    #         @classmethod
++    #         def initialize(cls):
++    #             calls.append(repr(cls))
++
++    #     InitializeTestClass.new()
++    #     self.assertEqual(len(calls), 1)
++    #     InitializeTestClass.new()
++    #     self.assertEqual(len(calls), 1)
+ 
+     def testStructReturnPy(self):
+         o = ReturnAStruct.alloc().init()
diff --git a/pkgs/development/python-modules/pyobjc-core/patches/upstream-splitsig-nsurl.patch b/pkgs/development/python-modules/pyobjc-core/patches/upstream-splitsig-nsurl.patch
new file mode 100644
index 000000000000..5ddd6f85cdc6
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-core/patches/upstream-splitsig-nsurl.patch
@@ -0,0 +1,11 @@
+--- a/PyObjCTest/test_splitsig.py
++++ b/PyObjCTest/test_splitsig.py
+@@ -102,6 +102,7 @@ def testSignatureCount(self):
+             # Unclear why this signature isn't correct, possibly due to the 'queue'.
+             # method is private anyway...
+             "SCN_setupDisplayLinkWithQueue_screen_policy_",
++            "isNSURL__",
+         ]
+ 
+         for cls in objc.getClassList():
+         
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 851b3f9c7d5b..93243ac428f4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12216,6 +12216,8 @@ self: super: with self; {
 
   pyobihai = callPackage ../development/python-modules/pyobihai { };
 
+  pyobjc-core = callPackage ../development/python-modules/pyobjc-core { };
+
   pyocd = callPackage ../development/python-modules/pyocd { };
 
   pyocd-pemicro = callPackage ../development/python-modules/pyocd-pemicro { };
