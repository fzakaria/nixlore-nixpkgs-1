From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setuptools-rust.tests: fix eval
Date: Wed, 07 Aug 2024 15:06:03 +0000
Message-ID: <333014.patch.06d2eb33e382@nixpkgs.nixlore.dev>
In-Reply-To: <333014@nixpkgs.nixlore.dev>
References: <333014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333014/commits/06d2eb33e382223220385579b1d24a4f1a97ae34
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maturin/package.nix           | 13 ++++-
 pkgs/by-name/ma/maturin/pyo3-test/default.nix | 50 ++++++++++++++++---
 pkgs/by-name/ma/maturin/pyo3-test/generic.nix | 49 ------------------
 .../setuptools-rust/default.nix               | 27 +++++++++-
 .../setuptools-rust/pyo3-test/default.nix     | 30 -----------
 5 files changed, 79 insertions(+), 90 deletions(-)
 delete mode 100644 pkgs/by-name/ma/maturin/pyo3-test/generic.nix
 delete mode 100644 pkgs/development/python-modules/setuptools-rust/pyo3-test/default.nix

diff --git a/pkgs/by-name/ma/maturin/package.nix b/pkgs/by-name/ma/maturin/package.nix
index 0a1087421c41..d075c1882bb9 100644
--- a/pkgs/by-name/ma/maturin/package.nix
+++ b/pkgs/by-name/ma/maturin/package.nix
@@ -1,5 +1,4 @@
 {
-  callPackage,
   lib,
   stdenv,
   fetchFromGitHub,
@@ -9,6 +8,7 @@
   testers,
   nix-update-script,
   maturin,
+  python3,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -35,7 +35,16 @@ rustPlatform.buildRustPackage rec {
   passthru = {
     tests = {
       version = testers.testVersion { package = maturin; };
-      pyo3 = callPackage ./pyo3-test { };
+      pyo3 = python3.pkgs.callPackage ./pyo3-test {
+        format = "pyproject";
+        buildAndTestSubdir = "examples/word-count";
+        preConfigure = "";
+
+        nativeBuildInputs = with rustPlatform; [
+          cargoSetupHook
+          maturinBuildHook
+        ];
+      };
     };
 
     updateScript = nix-update-script { };
diff --git a/pkgs/by-name/ma/maturin/pyo3-test/default.nix b/pkgs/by-name/ma/maturin/pyo3-test/default.nix
index 140d7154c6b6..8e0219d396a9 100644
--- a/pkgs/by-name/ma/maturin/pyo3-test/default.nix
+++ b/pkgs/by-name/ma/maturin/pyo3-test/default.nix
@@ -1,10 +1,46 @@
-{ python3, rustPlatform }:
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  rustPlatform,
 
-python3.pkgs.callPackage ./generic.nix {
-  buildAndTestSubdir = "examples/word-count";
+  # These are always passed as an override or as a callPackage option.
+  nativeBuildInputs,
+  buildAndTestSubdir,
+  format,
+  preConfigure,
+}:
 
-  nativeBuildInputs = with rustPlatform; [
-    cargoSetupHook
-    maturinBuildHook
-  ];
+buildPythonPackage rec {
+  pname = "word-count";
+  version = "0.13.2";
+
+  src = fetchFromGitHub {
+    owner = "PyO3";
+    repo = "pyo3";
+    rev = "v${version}";
+    hash = "sha256-NOMrrfo8WjlPhtGxWUOPJS/UDDdbLQRCXR++Zd6JmIA=";
+  };
+
+  cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };
+
+  postPatch = ''
+    ln -s ${./Cargo.lock} Cargo.lock
+  '';
+
+  inherit
+    buildAndTestSubdir
+    format
+    nativeBuildInputs
+    preConfigure
+    ;
+
+  pythonImportsCheck = [ "word_count" ];
+
+  meta = {
+    description = "PyO3 word count example";
+    homepage = "https://github.com/PyO3/pyo3";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+  };
 }
diff --git a/pkgs/by-name/ma/maturin/pyo3-test/generic.nix b/pkgs/by-name/ma/maturin/pyo3-test/generic.nix
deleted file mode 100644
index aed3e8a00770..000000000000
--- a/pkgs/by-name/ma/maturin/pyo3-test/generic.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-# Derivation prototype, used by maturin and setuptools-rust
-# passthrough tests.
-
-{
-  lib,
-  fetchFromGitHub,
-  python,
-  rustPlatform,
-
-  nativeBuildInputs,
-
-  buildAndTestSubdir ? null,
-  format ? "pyproject",
-  preConfigure ? "",
-}:
-
-python.pkgs.buildPythonPackage rec {
-  pname = "word-count";
-  version = "0.13.2";
-
-  src = fetchFromGitHub {
-    owner = "PyO3";
-    repo = "pyo3";
-    rev = "v${version}";
-    hash = "sha256-NOMrrfo8WjlPhtGxWUOPJS/UDDdbLQRCXR++Zd6JmIA=";
-  };
-
-  cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };
-
-  postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
-  '';
-
-  inherit
-    buildAndTestSubdir
-    format
-    nativeBuildInputs
-    preConfigure
-    ;
-
-  pythonImportsCheck = [ "word_count" ];
-
-  meta = {
-    description = "PyO3 word count example";
-    homepage = "https://github.com/PyO3/pyo3";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/setuptools-rust/default.nix b/pkgs/development/python-modules/setuptools-rust/default.nix
index 2e093e782306..89ece83ec054 100644
--- a/pkgs/development/python-modules/setuptools-rust/default.nix
+++ b/pkgs/development/python-modules/setuptools-rust/default.nix
@@ -1,11 +1,15 @@
 {
-  callPackage,
   lib,
   buildPythonPackage,
   fetchPypi,
+  maturin,
   pythonOlder,
+  rustPlatform,
+  rustc,
+  cargo,
   semantic-version,
   setuptools,
+  setuptools-rust,
   setuptools-scm,
   tomli,
   typing-extensions,
@@ -38,7 +42,26 @@ buildPythonPackage rec {
 
   doCheck = false;
 
-  passthru.tests.pyo3 = callPackage ./pyo3-test { };
+  passthru.tests = {
+    pyo3 = maturin.tests.pyo3.override {
+      format = "setuptools";
+      buildAndTestSubdir = null;
+
+      nativeBuildInputs =
+        [ setuptools-rust ]
+        ++ [
+          rustPlatform.cargoSetupHook
+          cargo
+          rustc
+        ];
+
+      preConfigure = ''
+        # sourceRoot puts Cargo.lock in the wrong place due to the
+        # example setup.
+        cd examples/word-count
+      '';
+    };
+  };
 
   meta = with lib; {
     description = "Setuptools plugin for Rust support";
diff --git a/pkgs/development/python-modules/setuptools-rust/pyo3-test/default.nix b/pkgs/development/python-modules/setuptools-rust/pyo3-test/default.nix
deleted file mode 100644
index b8f2c593a656..000000000000
--- a/pkgs/development/python-modules/setuptools-rust/pyo3-test/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  callPackage,
-  cargo,
-  rustPlatform,
-  rustc,
-  setuptools-rust,
-}:
-
-callPackage ../../../tools/rust/maturin/pyo3-test/generic.nix {
-  # Isolated builds break for this package, because PyO3 is not
-  # in the build root of the Python Package:
-  #
-  # https://github.com/pypa/pip/issues/6276
-  #
-  format = "setuptools";
-
-  nativeBuildInputs =
-    [ setuptools-rust ]
-    ++ [
-      rustPlatform.cargoSetupHook
-      cargo
-      rustc
-    ];
-
-  preConfigure = ''
-    # sourceRoot puts Cargo.lock in the wrong place due to the
-    # example setup.
-    cd examples/word-count
-  '';
-}
