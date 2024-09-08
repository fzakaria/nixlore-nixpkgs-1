From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.cython: rework checkPhase
Date: Sun, 08 Sep 2024 19:28:04 +0000
Message-ID: <340579.patch.54a55ac5294f@nixpkgs.nixlore.dev>
In-Reply-To: <340579@nixpkgs.nixlore.dev>
References: <340579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340579/commits/54a55ac5294fd55991a0c28d1056efd544b26f05
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cython/default.nix         | 66 ++++++++++---------
 1 file changed, 36 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/cython/default.nix b/pkgs/development/python-modules/cython/default.nix
index 1e26e490766e..bd32e5b250f9 100644
--- a/pkgs/development/python-modules/cython/default.nix
+++ b/pkgs/development/python-modules/cython/default.nix
@@ -12,24 +12,6 @@
   stdenv,
 }:
 
-let
-  excludedTests =
-    [ "reimport_from_subinterpreter" ]
-    # cython's testsuite is not working very well with libc++
-    # We are however optimistic about things outside of testsuite still working
-    ++ lib.optionals (stdenv.cc.isClang or false) [
-      "cpdef_extern_func"
-      "libcpp_algo"
-    ]
-    # Some tests in the test suite isn't working on aarch64. Disable them for
-    # now until upstream finds a workaround.
-    # Upstream issue here: https://github.com/cython/cython/issues/2308
-    ++ lib.optionals stdenv.isAarch64 [ "numpy_memoryview" ]
-    ++ lib.optionals stdenv.isi686 [
-      "future_division"
-      "overflow_check_longlong"
-    ];
-in
 buildPythonPackage rec {
   pname = "cython";
   version = "3.0.11";
@@ -54,21 +36,44 @@ buildPythonPackage rec {
 
   env.LC_ALL = "en_US.UTF-8";
 
-  checkPhase = ''
-    export HOME="$NIX_BUILD_TOP"
-    ${python.interpreter} runtests.py -j$NIX_BUILD_CORES \
-      --no-code-style \
-      ${
-        lib.optionalString (
-          builtins.length excludedTests != 0
-        ) ''--exclude="(${builtins.concatStringsSep "|" excludedTests})"''
-      }
-  '';
-
   # https://github.com/cython/cython/issues/2785
   # Temporary solution
   doCheck = false;
-  # doCheck = !stdenv.isDarwin;
+
+  checkPhase =
+    let
+      excludedTests =
+        [ "reimport_from_subinterpreter" ]
+        # cython's testsuite is not working very well with libc++
+        # We are however optimistic about things outside of testsuite still working
+        ++ lib.optionals (stdenv.cc.isClang or false) [
+          "cpdef_extern_func"
+          "libcpp_algo"
+        ]
+        # Some tests in the test suite aren't working on aarch64.
+        # Disable them for now until upstream finds a workaround.
+        # Upstream issue: https://github.com/cython/cython/issues/2308
+        ++ lib.optionals stdenv.isAarch64 [ "numpy_memoryview" ]
+        ++ lib.optionals stdenv.isi686 [
+          "future_division"
+          "overflow_check_longlong"
+        ];
+      commandline = builtins.concatStringsSep " " (
+        [
+          "-j$NIX_BUILD_CORES"
+          "--no-code-style"
+        ]
+        ++ lib.optionals (builtins.length excludedTests != 0) [
+          ''--exclude="(${builtins.concatStringsSep "|" excludedTests})"''
+        ]
+      );
+    in
+    ''
+      runHook preCheck
+      export HOME="$NIX_BUILD_TOP"
+      ${python.interpreter} runtests.py ${commandline}
+      runHook postCheck
+    '';
 
   passthru.tests = {
     inherit sage;
@@ -85,3 +90,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
   };
 }
+# TODO: investigate recursive loop when doCheck is true
