From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_treewide:_don=E2=80=99t_set_`ulimit_-n`_in_builds?=
Date: Mon, 28 Oct 2024 00:05:49 +0000
Message-ID: <351783.patch.ab996cdd9db5@nixpkgs.nixlore.dev>
In-Reply-To: <351783@nixpkgs.nixlore.dev>
References: <351783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351783/commits/ab996cdd9db5e88679b91a3b089d8bf0480fcddb
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now handled in the daemon’s environment.
---
 pkgs/by-name/bl/blockbook/package.nix         |  4 ----
 pkgs/by-name/ca/cargo-raze/package.nix        |  6 ------
 pkgs/by-name/ra/radicle-node/package.nix      |  2 --
 pkgs/development/libraries/duckdb/default.nix |  1 -
 .../python-modules/betterproto/default.nix    |  1 -
 .../python-modules/chromadb/default.nix       |  1 -
 .../python-modules/circus/default.nix         |  5 -----
 .../python-modules/gradio/default.nix         | 13 ++++--------
 .../python-modules/pyarrow/default.nix        | 17 ++++++---------
 .../python-modules/pygls/default.nix          |  5 -----
 .../python-modules/questionary/default.nix    |  4 ----
 .../python-modules/sanic/default.nix          | 21 +++++++------------
 pkgs/servers/polaris/default.nix              |  5 -----
 13 files changed, 18 insertions(+), 67 deletions(-)

diff --git a/pkgs/by-name/bl/blockbook/package.nix b/pkgs/by-name/bl/blockbook/package.nix
index 2dfde248b9b9..9c4421f8896b 100644
--- a/pkgs/by-name/bl/blockbook/package.nix
+++ b/pkgs/by-name/bl/blockbook/package.nix
@@ -54,10 +54,6 @@ buildGoModule rec {
     "-lstdc++"
   ];
 
-  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    ulimit -n 8192
-  '';
-
   subPackages = [ "." ];
 
   postInstall = ''
diff --git a/pkgs/by-name/ca/cargo-raze/package.nix b/pkgs/by-name/ca/cargo-raze/package.nix
index ca381ef562dd..49ccbf214184 100644
--- a/pkgs/by-name/ca/cargo-raze/package.nix
+++ b/pkgs/by-name/ca/cargo-raze/package.nix
@@ -38,12 +38,6 @@ rustPlatform.buildRustPackage {
     curl
   ] ++ lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.Security;
 
-  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # Darwin issue: Os { code: 24, kind: Uncategorized, message: "Too many open files" }
-    # https://github.com/google/cargo-raze/issues/544
-    ulimit -n 1024
-  '';
-
   __darwinAllowLocalNetworking = true;
 
   meta = {
diff --git a/pkgs/by-name/ra/radicle-node/package.nix b/pkgs/by-name/ra/radicle-node/package.nix
index 8482cf0b7ea5..9d77a9d3e73b 100644
--- a/pkgs/by-name/ra/radicle-node/package.nix
+++ b/pkgs/by-name/ra/radicle-node/package.nix
@@ -39,8 +39,6 @@
 
   preCheck = ''
     export PATH=$PATH:$PWD/target/${stdenv.hostPlatform.rust.rustcTargetSpec}/release
-    # Tests want to open many files.
-    ulimit -n 4096
   '';
   checkFlags = [
     "--skip=service::message::tests::test_node_announcement_validate"
diff --git a/pkgs/development/libraries/duckdb/default.nix b/pkgs/development/libraries/duckdb/default.nix
index 94a24f21ac9b..7656bd5f2b32 100644
--- a/pkgs/development/libraries/duckdb/default.nix
+++ b/pkgs/development/libraries/duckdb/default.nix
@@ -110,7 +110,6 @@ stdenv.mkDerivation (finalAttrs: {
     in
     ''
       runHook preInstallCheck
-      (($(ulimit -n) < 1024)) && ulimit -n 1024
 
       HOME="$(mktemp -d)" ${LD_LIBRARY_PATH}="$lib/lib" ./test/unittest ${toString excludes}
 
diff --git a/pkgs/development/python-modules/betterproto/default.nix b/pkgs/development/python-modules/betterproto/default.nix
index ab36e1dda562..00358e0cbdf9 100644
--- a/pkgs/development/python-modules/betterproto/default.nix
+++ b/pkgs/development/python-modules/betterproto/default.nix
@@ -61,7 +61,6 @@ buildPythonPackage rec {
   # The tests require the generation of code before execution. This requires
   # the protoc-gen-python_betterproto script from the package to be on PATH.
   preCheck = ''
-    (($(ulimit -n) < 1024)) && ulimit -n 1024
     export PATH=$PATH:$out/bin
     patchShebangs src/betterproto/plugin/main.py
     ${python.interpreter} -m tests.generate
diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
index f562bbcaf709..b479668ab0a3 100644
--- a/pkgs/development/python-modules/chromadb/default.nix
+++ b/pkgs/development/python-modules/chromadb/default.nix
@@ -141,7 +141,6 @@ buildPythonPackage rec {
   pytestFlagsArray = [ "-x" ];
 
   preCheck = ''
-    (($(ulimit -n) < 1024)) && ulimit -n 1024
     export HOME=$(mktemp -d)
   '';
 
diff --git a/pkgs/development/python-modules/circus/default.nix b/pkgs/development/python-modules/circus/default.nix
index 392a056df64f..c0c4e2748b6a 100644
--- a/pkgs/development/python-modules/circus/default.nix
+++ b/pkgs/development/python-modules/circus/default.nix
@@ -37,11 +37,6 @@ buildPythonPackage rec {
     pyyaml
   ];
 
-  # On darwin: Too many open files
-  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    ulimit -n 1024
-  '';
-
   disabledTests = [
     # these tests raise circus.tests.support.TimeoutException
     "test_add_start"
diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index 05b8098aa639..52df15c1b2a8 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -160,15 +160,10 @@ buildPythonPackage rec {
 
   # Add a pytest hook skipping tests that access network, marking them as "Expected fail" (xfail).
   # We additionally xfail FileNotFoundError, since the gradio devs often fail to upload test assets to pypi.
-  preCheck =
-    ''
-      export HOME=$TMPDIR
-      cat ${./conftest-skip-network-errors.py} >> test/conftest.py
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      # OSError: [Errno 24] Too many open files
-      ulimit -n 4096
-    '';
+  preCheck = ''
+    export HOME=$TMPDIR
+    cat ${./conftest-skip-network-errors.py} >> test/conftest.py
+  '';
 
   disabledTests =
     [
diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
index 46a1151edd04..4fc2b5edd550 100644
--- a/pkgs/development/python-modules/pyarrow/default.nix
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -144,17 +144,12 @@ buildPythonPackage rec {
 
   dontUseSetuptoolsCheck = true;
 
-  preCheck =
-    ''
-      shopt -s extglob
-      rm -r pyarrow/!(conftest.py|tests)
-      mv pyarrow/conftest.py pyarrow/tests/parent_conftest.py
-      substituteInPlace pyarrow/tests/conftest.py --replace ..conftest .parent_conftest
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      # OSError: [Errno 24] Too many open files
-      ulimit -n 1024
-    '';
+  preCheck = ''
+    shopt -s extglob
+    rm -r pyarrow/!(conftest.py|tests)
+    mv pyarrow/conftest.py pyarrow/tests/parent_conftest.py
+    substituteInPlace pyarrow/tests/conftest.py --replace ..conftest .parent_conftest
+  '';
 
   pythonImportsCheck =
     [ "pyarrow" ]
diff --git a/pkgs/development/python-modules/pygls/default.nix b/pkgs/development/python-modules/pygls/default.nix
index 48791db6a275..1887f7abe756 100644
--- a/pkgs/development/python-modules/pygls/default.nix
+++ b/pkgs/development/python-modules/pygls/default.nix
@@ -52,11 +52,6 @@ buildPythonPackage rec {
   # Fixes hanging tests on Darwin
   __darwinAllowLocalNetworking = true;
 
-  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # Darwin issue: OSError: [Errno 24] Too many open files
-    ulimit -n 1024
-  '';
-
   pythonImportsCheck = [ "pygls" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/questionary/default.nix b/pkgs/development/python-modules/questionary/default.nix
index 9663e8e1fdd1..87df21e79a80 100644
--- a/pkgs/development/python-modules/questionary/default.nix
+++ b/pkgs/development/python-modules/questionary/default.nix
@@ -33,10 +33,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    ulimit -n 1024
-  '';
-
   disabledTests = [
     # RuntimeError: no running event loop
     "test_blank_line_fix"
diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
index 05cdff616166..445907dc7105 100644
--- a/pkgs/development/python-modules/sanic/default.nix
+++ b/pkgs/development/python-modules/sanic/default.nix
@@ -73,19 +73,14 @@ buildPythonPackage rec {
 
   inherit doCheck;
 
-  preCheck =
-    ''
-      # Some tests depends on sanic on PATH
-      PATH="$out/bin:$PATH"
-      PYTHONPATH=$PWD:$PYTHONPATH
-
-      # needed for relative paths for some packages
-      cd tests
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      # OSError: [Errno 24] Too many open files
-      ulimit -n 1024
-    '';
+  preCheck = ''
+    # Some tests depends on sanic on PATH
+    PATH="$out/bin:$PATH"
+    PYTHONPATH=$PWD:$PYTHONPATH
+
+    # needed for relative paths for some packages
+    cd tests
+  '';
 
   # uvloop usage is buggy
   #SANIC_NO_UVLOOP = true;
diff --git a/pkgs/servers/polaris/default.nix b/pkgs/servers/polaris/default.nix
index ee8ea856c939..a6e6bb3f7068 100644
--- a/pkgs/servers/polaris/default.nix
+++ b/pkgs/servers/polaris/default.nix
@@ -49,11 +49,6 @@ rustPlatform.buildRustPackage rec {
     cp -a docs/swagger $out/share/polaris-swagger
   '';
 
-  preCheck = ''
-    # 'Err' value: Os { code: 24, kind: Uncategorized, message: "Too many open files" }
-    ulimit -n 4096
-  '';
-
   __darwinAllowLocalNetworking = true;
 
   passthru.tests = nixosTests.polaris;
