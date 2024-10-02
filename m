From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] xrootd: remove test-runner
Date: Wed, 02 Oct 2024 15:24:37 +0000
Message-ID: <345954.patch.685c8307326e@nixpkgs.nixlore.dev>
In-Reply-To: <345954@nixpkgs.nixlore.dev>
References: <345954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345954/commits/685c8307326eccb5fc7ac61f1032871020791833
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

XRootD 5.7.1 no longer provides bin/test-runner.
---
 pkgs/by-name/xr/xrootd/package.nix     | 36 +++++++++++---------------
 pkgs/by-name/xr/xrootd/test-runner.nix | 24 -----------------
 2 files changed, 15 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/by-name/xr/xrootd/test-runner.nix

diff --git a/pkgs/by-name/xr/xrootd/package.nix b/pkgs/by-name/xr/xrootd/package.nix
index 308a389eae47..18dd045d8d87 100644
--- a/pkgs/by-name/xr/xrootd/package.nix
+++ b/pkgs/by-name/xr/xrootd/package.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   davix,
   cmake,
-  cppunit,
   gtest,
   makeWrapper,
   pkg-config,
@@ -22,8 +21,6 @@
   systemd,
   voms,
   zlib,
-  # Build bin/test-runner
-  enableTestRunner ? true,
   # If not null, the builder will
   # move "$out/etc" to "$out/etc.orig" and symlink "$out/etc" to externalEtc.
   externalEtc ? "/etc",
@@ -87,10 +84,6 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       systemd
       voms
-    ]
-    ++ lib.optionals enableTestRunner [
-      gtest
-      cppunit
     ];
 
   # https://github.com/xrootd/xrootd/blob/master/packaging/rhel/xrootd.spec.in#L665-L675=
@@ -118,20 +111,21 @@ stdenv.mkDerivation (finalAttrs: {
       install -m 644 -t "$out/lib/systemd/system" ../packaging/common/*.service ../packaging/common/*.socket
     '';
 
-  cmakeFlags =
-    [
-      (lib.cmakeFeature "XRootD_VERSION_STRING" finalAttrs.version)
-      (lib.cmakeBool "FORCE_ENABLED" true)
-      (lib.cmakeBool "ENABLE_DAVIX" true)
-      (lib.cmakeBool "ENABLE_FUSE" (!stdenv.hostPlatform.isDarwin)) # XRootD doesn't support MacFUSE
-      (lib.cmakeBool "ENABLE_MACAROONS" false)
-      (lib.cmakeBool "ENABLE_PYTHON" false) # built separately
-      (lib.cmakeBool "ENABLE_SCITOKENS" true)
-      (lib.cmakeBool "ENABLE_VOMS" stdenv.hostPlatform.isLinux)
-    ]
-    ++ lib.optionals enableTestRunner [
-      (lib.cmakeBool "ENABLE_TESTS" true)
-    ];
+  cmakeFlags = [
+    (lib.cmakeFeature "XRootD_VERSION_STRING" finalAttrs.version)
+    (lib.cmakeBool "FORCE_ENABLED" true)
+    (lib.cmakeBool "ENABLE_DAVIX" true)
+    (lib.cmakeBool "ENABLE_FUSE" (!stdenv.hostPlatform.isDarwin)) # XRootD doesn't support MacFUSE
+    (lib.cmakeBool "ENABLE_MACAROONS" false)
+    (lib.cmakeBool "ENABLE_PYTHON" false) # built separately
+    (lib.cmakeBool "ENABLE_SCITOKENS" true)
+    (lib.cmakeBool "ENABLE_TESTS" finalAttrs.doCheck)
+    (lib.cmakeBool "ENABLE_VOMS" stdenv.hostPlatform.isLinux)
+  ];
+
+  # TODO(@ShamrockLee): Enable the checks.
+  doCheck = false;
+  checkInputs = [ gtest ];
 
   postFixup = lib.optionalString (externalEtc != null) ''
     moveToOutput etc "$etc"
diff --git a/pkgs/by-name/xr/xrootd/test-runner.nix b/pkgs/by-name/xr/xrootd/test-runner.nix
deleted file mode 100644
index b878febc7bff..000000000000
--- a/pkgs/by-name/xr/xrootd/test-runner.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ runCommand, xrootd }:
-
-# These tests are specified in the test procedure of the upstream CD:
-# https://github.com/xrootd/xrootd/blob/master/.github/workflows/build.yml#L90-L98
-runCommand "${xrootd.pname}-run-tests-${xrootd.version}" {
-  testRunnerPath = "${xrootd}/bin/test-runner";
-  testLibraries = [ "XrdClTests" ];
-  XrdClTestsSuites = [ "UtilsTest" "SocketTest" "PollerTest" ];
-  pname = "${xrootd.pname}-run-tests";
-  inherit (xrootd) version;
-  meta.mainProgram = "test-runner";
-} ''
-  for testLibrary in $testLibraries; do
-    echo "Testing $testLibrary"
-    testLibraryPath="${xrootd.out}/lib/lib''${testLibrary}.so"
-    testsuiteVarname="''${testLibrary}Suites"
-    for testsuite in ''${!testsuiteVarname}; do
-      echo "Doing test $testsuite"
-      "$testRunnerPath" "$testLibraryPath" "All Tests/$testsuite/"
-    done
-  done
-  mkdir -p "$out/bin"
-  ln -s "$testRunnerPath" "$out/bin/test-runner"
-''
