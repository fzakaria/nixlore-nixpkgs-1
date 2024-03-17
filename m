From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] thrift: 0.18.1 -> 0.20.0
Date: Sun, 17 Mar 2024 21:59:36 +0000
Message-ID: <296770.patch.7f9889103cda@nixpkgs.nixlore.dev>
In-Reply-To: <296770@nixpkgs.nixlore.dev>
References: <296770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296770/commits/7f9889103cda69cea259da3815d823e93356ef35
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apache/thrift/compare/v0.18.1...v0.20.0
---
 pkgs/development/libraries/thrift/default.nix | 118 ++++++++----------
 .../thrift/disable-failing-test.patch         |  12 --
 2 files changed, 55 insertions(+), 75 deletions(-)
 delete mode 100644 pkgs/development/libraries/thrift/disable-failing-test.patch

diff --git a/pkgs/development/libraries/thrift/default.nix b/pkgs/development/libraries/thrift/default.nix
index 4b723c4ebc31..2686aa181b18 100644
--- a/pkgs/development/libraries/thrift/default.nix
+++ b/pkgs/development/libraries/thrift/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
-, fetchurl
-, fetchpatch
+, fetchFromGitHub
 , boost
 , zlib
 , libevent
@@ -11,6 +10,7 @@
 , pkg-config
 , bison
 , flex
+, glibcLocales
 , nix-update-script
 , testers
 , static ? stdenv.hostPlatform.isStatic
@@ -18,10 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "thrift";
-  version = "0.18.1";
+  version = "0.20.0";
 
-    url = "https://archive.apache.org/dist/thrift/${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
-    hash = "sha256-BMbxDl14jKeOE+4u8NIVLHsHDAr1VIPWuULinP8pZyY=";
+  src = fetchFromGitHub {
+    owner = "apache";
+    repo = "thrift";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-cwFTcaNHq8/JJcQxWSelwAGOLvZHoMmjGV3HBumgcWo=";
   };
 
   # Workaround to make the Python wrapper not drop this package:
@@ -40,7 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     boost
   ] ++ lib.optionals (!static) [
-    (python3.withPackages (ps: [ps.twisted]))
+    (python3.withPackages (ps: [
+      ps.tornado
+      ps.twisted
+    ]))
   ];
 
   propagatedBuildInputs = [
@@ -68,72 +74,57 @@ stdenv.mkDerivation (finalAttrs: {
     export PY_PREFIX=$out
   '';
 
-  patches = [
-    # ToStringTest.cpp is failing from some reason due to locale issue, this
-    # doesn't disable all UnitTests as in Darwin.
-    ./disable-failing-test.patch
-    (fetchpatch {
-      name = "setuptools-gte-62.1.0.patch"; # https://github.com/apache/thrift/pull/2635
-      url = "https://github.com/apache/thrift/commit/c41ad9d5119e9bdae1746167e77e224f390f2c42.diff";
-      hash = "sha256-FkErrg/6vXTomS4AsCsld7t+Iccc55ZiDaNjJ3W1km0=";
-    })
-    (fetchpatch {
-      name = "thrift-install-FindLibevent.patch"; # https://github.com/apache/thrift/pull/2726
-      url = "https://github.com/apache/thrift/commit/2ab850824f75d448f2ba14a468fb77d2594998df.diff";
-      hash = "sha256-ejMKFG/cJgoPlAFzVDPI4vIIL7URqaG06/IWdQ2NkhY=";
-    })
-    (fetchpatch {
-      name = "thrift-fix-tests-OpenSSL3.patch"; # https://github.com/apache/thrift/pull/2760
-      url = "https://github.com/apache/thrift/commit/eae3ac418f36c73833746bcd53e69ed8a12f0e1a.diff";
-      hash = "sha256-0jlN4fo94cfGFUKcLFQgVMI/x7uxn5OiLiFk6txVPzs=";
-    })
-  ];
-
   cmakeFlags = [
-    "-DBUILD_JAVASCRIPT:BOOL=OFF"
-    "-DBUILD_NODEJS:BOOL=OFF"
+    (lib.cmakeBool "BUILD_JAVASCRIPT" false)
+    (lib.cmakeBool "BUILD_NODEJS" false)
 
     # FIXME: Fails to link in static mode with undefined reference to
     # `boost::unit_test::unit_test_main(bool (*)(), int, char**)'
-    "-DBUILD_TESTING:BOOL=${if static then "OFF" else "ON"}"
-  ] ++ lib.optionals static [
-    "-DWITH_STATIC_LIB:BOOL=ON"
-    "-DOPENSSL_USE_STATIC_LIBS=ON"
-  ];
-
-  disabledTests = [
-    "PythonTestSSLSocket"
-    "PythonThriftTNonblockingServer"
-  ] ++ lib.optionals stdenv.isDarwin [
-    # Tests that hang up in the Darwin sandbox
-    "SecurityTest"
-    "SecurityFromBufferTest"
-    "python_test"
-
-    # fails on hydra, passes locally
-    "concurrency_test"
-
-    # Tests that fail in the Darwin sandbox when trying to use network
-    "UnitTests"
-    "TInterruptTest"
-    "TServerIntegrationTest"
-    "processor"
-    "TNonblockingServerTest"
-    "TNonblockingSSLServerTest"
-    "StressTest"
-    "StressTestConcurrent"
-    "StressTestNonBlocking"
+    (lib.cmakeBool "BUILD_TESTING" (!static))
+    (lib.cmakeBool "WITH_STATIC_LIB" static)
+    (lib.cmakeBool "OPENSSL_USE_STATIC_LIBS" static)
   ];
 
   doCheck = !static;
 
-  checkPhase = ''
-    runHook preCheck
-
-    ${lib.optionalString stdenv.isDarwin "DY"}LD_LIBRARY_PATH=$PWD/lib ctest -E "($(echo "$disabledTests" | tr " " "|"))"
+  nativeCheckInputs = [
+    glibcLocales
+  ];
 
-    runHook postCheck
-  '';
+  checkPhase =
+    let
+      disabledTests = [
+        "PythonTestSSLSocket"
+        "PythonThriftTNonblockingServer"
+        "python_test"
+      ] ++ lib.optionals stdenv.isDarwin [
+        # Tests that hang up in the Darwin sandbox
+        "SecurityTest"
+        "SecurityFromBufferTest"
+
+        # fails on hydra, passes locally
+        "concurrency_test"
+
+        # Tests that fail in the Darwin sandbox when trying to use network
+        "UnitTests"
+        "TInterruptTest"
+        "TServerIntegrationTest"
+        "processor"
+        "TNonblockingServerTest"
+        "TNonblockingSSLServerTest"
+        "StressTest"
+        "StressTestConcurrent"
+        "StressTestNonBlocking"
+      ];
+    in ''
+      runHook preCheck
+
+      export LD_LIBRARY_PATH=$PWD/lib
+      export DYLD_LIBRARY_PATH=$PWD/lib
+      ctest -E '^${lib.concatStringsSep "|" disabledTests}$'
+
+      runHook postCheck
+    '';
 
   enableParallelChecking = false;
 
@@ -149,6 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library for scalable cross-language services";
     mainProgram = "thrift";
     homepage = "https://thrift.apache.org/";
+    changelog = "https://github.com/apache/thrift/blob/v${finalAttrs.version}/CHANGES.md";
     license = licenses.asl20;
     platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ bjornfor anthonyroussel ];
diff --git a/pkgs/development/libraries/thrift/disable-failing-test.patch b/pkgs/development/libraries/thrift/disable-failing-test.patch
deleted file mode 100644
index 4307d58ddedb..000000000000
--- a/pkgs/development/libraries/thrift/disable-failing-test.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git i/lib/cpp/test/CMakeLists.txt w/lib/cpp/test/CMakeLists.txt
-index 19854e1a3..9d428a166 100644
---- i/lib/cpp/test/CMakeLists.txt
-+++ w/lib/cpp/test/CMakeLists.txt
-@@ -77,7 +77,6 @@ set(UnitTest_SOURCES
-     TMemoryBufferTest.cpp
-     TBufferBaseTest.cpp
-     Base64Test.cpp
--    ToStringTest.cpp
-     TypedefTest.cpp
-     TServerSocketTest.cpp
-     TServerTransportTest.cpp
