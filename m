From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python313Packages.twisted: 24.7.0 -> 24.10.0
Date: Fri, 08 Nov 2024 22:48:26 +0000
Message-ID: <354627.patch.d27de45c2070@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/d27de45c207035e85cce9f8079e831fc9fff843c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/twisted/twisted/blob/twisted-24.10.0/NEWS.rst
---
 .../python-modules/twisted/default.nix        | 186 ++++++++++--------
 1 file changed, 105 insertions(+), 81 deletions(-)

diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
index 6a6b752ab8a2..c8efec9a5e1a 100644
--- a/pkgs/development/python-modules/twisted/default.nix
+++ b/pkgs/development/python-modules/twisted/default.nix
@@ -2,9 +2,9 @@
   lib,
   stdenv,
   buildPythonPackage,
+  pythonAtLeast,
   pythonOlder,
   fetchPypi,
-  fetchpatch,
   python,
 
   # build-system
@@ -27,7 +27,6 @@
   h2,
   idna,
   priority,
-  pyasn1,
   pyopenssl,
   pyserial,
   service-identity,
@@ -41,6 +40,7 @@
 
   # for passthru.tests
   cassandra-driver,
+  httpx,
   klein,
   magic-wormhole,
   scrapy,
@@ -55,7 +55,7 @@
 
 buildPythonPackage rec {
   pname = "twisted";
-  version = "24.7.0";
+  version = "24.10.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.6";
@@ -63,25 +63,9 @@ buildPythonPackage rec {
   src = fetchPypi {
     inherit pname version;
     extension = "tar.gz";
-    hash = "sha256-WmAUfwRBh6En7H2pbRcNSbzOUMb9NvWU5g9Fh+/005Q=";
+    hash = "sha256-ApUSmWcllf6g9w+i1fe149VoNhV+2miFmmrWSS02dW4=";
   };
 
-  patches = [
-    (fetchpatch {
-      # Conditionally skip tests that require METHOD_CRYPT
-      # https://github.com/twisted/twisted/pull/11827
-      url = "https://github.com/mweinelt/twisted/commit/e69e652de671aac0abf5c7e6c662fc5172758c5a.patch";
-      hash = "sha256-LmvKUTViZoY/TPBmSlx4S9FbJNZfB5cxzn/YcciDmoI=";
-    })
-
-    (fetchpatch {
-      name = "python-3.12.6.patch";
-      url = "https://github.com/twisted/twisted/commit/3422f7988e3d42e6e5184acd65f103fd28750648.patch";
-      excludes = [ ".github/workflows/test.yaml" ];
-      hash = "sha256-/UmrHdWaApytkEDZiISjPGzpWv/Yxe/xjvr9GOjMPmQ=";
-    })
-  ];
-
   __darwinAllowLocalNetworking = true;
 
   nativeBuildInputs = [
@@ -101,66 +85,98 @@ buildPythonPackage rec {
   ];
 
   postPatch =
-    ''
-      echo 'ListingTests.test_localeIndependent.skip = "Timezone issue"'>> src/twisted/conch/test/test_cftp.py
-      echo 'ListingTests.test_newFile.skip = "Timezone issue"'>> src/twisted/conch/test/test_cftp.py
-      echo 'ListingTests.test_newSingleDigitDayOfMonth.skip = "Timezone issue"'>> src/twisted/conch/test/test_cftp.py
-      echo 'ListingTests.test_oldFile.skip = "Timezone issue"'>> src/twisted/conch/test/test_cftp.py
-      echo 'ListingTests.test_oldSingleDigitDayOfMonth.skip = "Timezone issue"'>> src/twisted/conch/test/test_cftp.py
-
-      echo 'WrapClientTLSParserTests.test_tls.skip = "pyopenssl update"' >> src/twisted/internet/test/test_endpoints.py
-      echo 'UNIXTestsBuilder_AsyncioSelectorReactorTests.test_sendFileDescriptorTriggersPauseProducing.skip = "sendFileDescriptor producer was not paused"'>> src/twisted/internet/test/test_unix.py
-      echo 'UNIXTestsBuilder_SelectReactorTests.test_sendFileDescriptorTriggersPauseProducing.skip = "sendFileDescriptor producer was not paused"'>> src/twisted/internet/test/test_unix.py
-
-      echo 'FileObserverTests.test_getTimezoneOffsetEastOfUTC.skip = "mktime argument out of range"'>> src/twisted/test/test_log.py
-      echo 'FileObserverTests.test_getTimezoneOffsetWestOfUTC.skip = "mktime argument out of range"'>> src/twisted/test/test_log.py
-      echo 'FileObserverTests.test_getTimezoneOffsetWithoutDaylightSavingTime.skip = "tuple differs, values not"'>> src/twisted/test/test_log.py
-
-      echo 'FileDescriptorTests.test_expectedFDs.skip = "Expected duplicate file descriptor to be greater than original"' >> src/twisted/internet/test/test_posixprocess.py
-
-      echo 'MulticastTests.test_joinLeave.skip = "No such device"'>> src/twisted/test/test_udp.py
-      echo 'MulticastTests.test_loopback.skip = "No such device"'>> src/twisted/test/test_udp.py
-      echo 'MulticastTests.test_multicast.skip = "Reactor was unclean"'>> src/twisted/test/test_udp.py
-      echo 'MulticastTests.test_multiListen.skip = "No such device"'>> src/twisted/test/test_udp.py
-
-      # fails since migrating to libxcrypt
-      echo 'HelperTests.test_refuteCryptedPassword.skip = "OSError: Invalid argument"' >> src/twisted/conch/test/test_checkers.py
-
-      # expectation mismatch with `python -m twisted --help` and `python -m twisted.trial --help` usage output
-      echo 'MainTests.test_twisted.skip = "Expectation Mismatch"' >> src/twisted/test/test_main.py
-      echo 'MainTests.test_trial.skip = "Expectation Mismatch"' >> src/twisted/test/test_main.py
-
-      # tests for missing https support in usage
-      echo 'ServiceTests.test_HTTPSFailureOnMissingSSL.skip = "Expectation Mismatch"' >> src/twisted/web/test/test_tap.py
-
-      # fail on Python 3.12
-      echo 'WorkerReporterTests.test_addSkipPyunit.skip = "'WorkerReporter' object has no attribute '_testStarted'"' >> src/twisted/trial/_dist/test/test_workerreporter.py
-      echo 'LocalWorkerAMPTests.test_runSkip.skip = "twisted.protocols.amp.UnknownRemoteError: Code<UNKNOWN>: Unknown Error"' >> src/twisted/trial/_dist/test/test_worker.py
-
-      # https://github.com/twisted/twisted/issues/12194
-      echo 'FlattenerErrorTests.test_asynchronousFlattenError.skip = "builtins.KeyError: 'root'"' >> src/twisted/web/test/test_flatten.py
-      echo 'FlattenerErrorTests.test_cancel.skip = "builtins.KeyError: 'root'"' >> src/twisted/web/test/test_flatten.py
-
-      # not packaged
-      substituteInPlace src/twisted/test/test_failure.py \
-        --replace "from cython_test_exception_raiser import raiser  # type: ignore[import]" "raiser = None"
-    ''
+    let
+      skippedTests =
+        {
+          "src/twisted/conch/test/test_cftp.py" = [
+            # timezone issues
+            "ListingTests.test_localeIndependent"
+            "ListingTests.test_newSingleDigitDayOfMonth"
+            "ListingTests.test_oldFile"
+            "ListingTests.test_oldSingleDigitDayOfMonth"
+            "ListingTests.test_newFile"
+          ];
+          "src/twisted/test/test_log.py" = [
+            # wrong timezone offset calculation
+            "FileObserverTests.test_getTimezoneOffsetEastOfUTC"
+            "FileObserverTests.test_getTimezoneOffsetWestOfUTC"
+            "FileObserverTests.test_getTimezoneOffsetWithoutDaylightSavingTime"
+          ];
+          "src/twisted/test/test_udp.py" = [
+            # "No such device" (No multicast support in the build sandbox)
+            "MulticastTests.test_joinLeave"
+            "MulticastTests.test_loopback"
+            "MulticastTests.test_multicast"
+            "MulticastTests.test_multiListen"
+          ];
+        }
+        // lib.optionalAttrs (pythonAtLeast "3.12") {
+          "src/twisted/trial/_dist/test/test_workerreporter.py" = [
+            "WorkerReporterTests.test_addSkipPyunit"
+          ];
+          "src/twisted/trial/_dist/test/test_worker.py" = [
+            "LocalWorkerAMPTests.test_runSkip"
+          ];
+        }
+        // lib.optionalAttrs (pythonOlder "3.13") {
+          # missing ciphers in the crypt module due to libxcrypt
+          "src/twisted/web/test/test_tap.py" = [
+            "ServiceTests.test_HTTPSFailureOnMissingSSL"
+            "ServiceTests.test_HTTPSFailureOnMissingSSL"
+          ];
+          "src/twisted/conch/test/test_checkers.py" = [
+            "HelperTests.test_refuteCryptedPassword"
+            "HelperTests.test_verifyCryptedPassword"
+            "HelperTests.test_verifyCryptedPasswordMD5"
+            "UNIXPasswordDatabaseTests.test_defaultCheckers"
+            "UNIXPasswordDatabaseTests.test_passInCheckers"
+          ];
+          "src/twisted/cred/test/test_strcred.py" = [
+            "UnixCheckerTests.test_isChecker"
+            "UnixCheckerTests.test_unixCheckerFailsPassword"
+            "UnixCheckerTests.test_unixCheckerFailsPasswordBytes"
+            "UnixCheckerTests.test_unixCheckerFailsUsername"
+            "UnixCheckerTests.test_unixCheckerFailsUsernameBytes"
+            "UnixCheckerTests.test_unixCheckerSucceeds"
+            "UnixCheckerTests.test_unixCheckerSucceedsBytes"
+            "CryptTests.test_verifyCryptedPassword"
+            "CryptTests.test_verifyCryptedPasswordOSError"
+          ];
+          # dependant on UnixCheckerTests.test_isChecker
+          "src/twisted/cred/test/test_cred.py" = [
+            "HashedPasswordOnDiskDatabaseTests.testBadCredentials"
+            "HashedPasswordOnDiskDatabaseTests.testGoodCredentials"
+            "HashedPasswordOnDiskDatabaseTests.testGoodCredentials_login"
+            "HashedPasswordOnDiskDatabaseTests.testHashedCredentials"
+          ];
+        }
+        // lib.optionalAttrs (pythonAtLeast "3.13") {
+          "src/twisted/web/test/test_flatten.py" = [
+            "FlattenerErrorTests.test_asynchronousFlattenError"
+            "FlattenerErrorTests.test_cancel"
+          ];
+        }
+        // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+          "src/twisted/internet/test/test_process.py" = [
+            # invalid syntaax
+            "ProcessTestsBuilder_AsyncioSelectorReactorTests.test_openFileDescriptors"
+            "ProcessTestsBuilder_SelectReactorTests.test_openFileDescriptors"
+            # exit code 120
+            "ProcessTestsBuilder_AsyncioSelectorReactorTests.test_processEnded"
+            "ProcessTestsBuilder_SelectReactorTests.test_processEnded"
+          ];
+        };
+    in
+    lib.concatStringsSep "\n" (
+      lib.mapAttrsToList (
+        file: tests: lib.concatMapStringsSep "\n" (test: ''echo '${test}.skip = ""' >> "${file}"'') tests
+      ) skippedTests
+    )
     + lib.optionalString stdenv.hostPlatform.isLinux ''
-      echo 'PTYProcessTestsBuilder_EPollReactorTests.test_openFileDescriptors.skip = "invalid syntax"'>> src/twisted/internet/test/test_process.py
-      echo 'PTYProcessTestsBuilder_PollReactorTests.test_openFileDescriptors.skip = "invalid syntax"'>> src/twisted/internet/test/test_process.py
-      echo 'UNIXTestsBuilder_EPollReactorTests.test_sendFileDescriptorTriggersPauseProducing.skip = "sendFileDescriptor producer was not paused"'>> src/twisted/internet/test/test_unix.py
-      echo 'UNIXTestsBuilder_PollReactorTests.test_sendFileDescriptorTriggersPauseProducing.skip = "sendFileDescriptor producer was not paused"'>> src/twisted/internet/test/test_unix.py
-
       # Patch t.p._inotify to point to libc. Without this,
       # twisted.python.runtime.platform.supportsINotify() == False
-      substituteInPlace src/twisted/python/_inotify.py --replace \
+      substituteInPlace src/twisted/python/_inotify.py --replace-fail \
         "ctypes.util.find_library(\"c\")" "'${stdenv.cc.libc}/lib/libc.so.6'"
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      echo 'ProcessTestsBuilder_AsyncioSelectorReactorTests.test_openFileDescriptors.skip = "invalid syntax"'>> src/twisted/internet/test/test_process.py
-      echo 'ProcessTestsBuilder_SelectReactorTests.test_openFileDescriptors.skip = "invalid syntax"'>> src/twisted/internet/test/test_process.py
-      echo 'ProcessTestsBuilder_AsyncioSelectorReactorTests.test_processEnded.skip = "exit code 120"' >> src/twisted/internet/test/test_process.py
-      echo 'ProcessTestsBuilder_SelectReactorTests.test_processEnded.skip = "exit code 120"' >> src/twisted/internet/test/test_process.py
     '';
 
   # Generate Twisted's plug-in cache. Twisted users must do it as well. See
@@ -172,12 +188,10 @@ buildPythonPackage rec {
 
   nativeCheckInputs =
     [
-      cython-test-exception-raiser
       git
       glibcLocales
-      hypothesis
-      pyhamcrest
     ]
+    ++ optional-dependencies.test
     ++ optional-dependencies.conch
     ++ optional-dependencies.http2
     ++ optional-dependencies.serial
@@ -186,11 +200,16 @@ buildPythonPackage rec {
       !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)
     ) optional-dependencies.tls;
 
-  checkPhase = ''
+  preCheck = ''
     export SOURCE_DATE_EPOCH=315532800
     export PATH=$out/bin:$PATH
+  '';
+
+  checkPhase = ''
+    runHook preCheck
     # race conditions when running in paralell
     ${python.interpreter} -m twisted.trial -j1 twisted
+    runHook postCheck
   '';
 
   optional-dependencies = {
@@ -198,13 +217,18 @@ buildPythonPackage rec {
       appdirs
       bcrypt
       cryptography
-      pyasn1
     ];
     http2 = [
       h2
       priority
     ];
     serial = [ pyserial ];
+    test = [
+      cython-test-exception-raiser
+      pyhamcrest
+      hypothesis
+      httpx
+    ] ++ httpx.optional-dependencies.http2;
     tls = [
       idna
       pyopenssl
