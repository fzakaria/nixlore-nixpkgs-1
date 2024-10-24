From: "comavius" <comavius@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages: qiskit: run nixfmt
Date: Thu, 24 Oct 2024 13:23:33 +0000
Message-ID: <350943.patch.18e76c8cf906@nixpkgs.nixlore.dev>
In-Reply-To: <350943@nixpkgs.nixlore.dev>
References: <350943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350943/commits/18e76c8cf906ee6642c9ba5ad2799064a9699995
X-GitHub-Login: comavius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qiskit/default.nix         | 57 +++++--------------
 .../python-modules/rustworkx/default.nix      | 33 +++--------
 2 files changed, 20 insertions(+), 70 deletions(-)

diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
index c47702e001f9..1be76b36ff5a 100644
--- a/pkgs/development/python-modules/qiskit/default.nix
+++ b/pkgs/development/python-modules/qiskit/default.nix
@@ -1,35 +1,14 @@
-{
-  lib,
-  pythonOlder,
-  pythonAtLeast,
-  buildPythonPackage,
-  fetchFromGitHub,
+{ lib, pythonOlder, pythonAtLeast, buildPythonPackage, fetchFromGitHub,
 
-  # build-system
-  setuptools,
-  setuptools-rust,
-  rustPlatform,
-  rustc,
-  cargo,
+# build-system
+setuptools, setuptools-rust, rustPlatform, rustc, cargo,
 
-
-  # Python Inputs
-  rustworkx,
-  numpy,
-  scipy,
-  sympy,
-  dill,
-  python-dateutil,
-  stevedore,
-  typing-extensions,
-  symengine,
-  # Optional inputs
-  withOptionalPackages ? true,
-  qiskit-finance,
-  qiskit-machine-learning,
-  qiskit-nature,
-  qiskit-optimization,
-}:
+# Python Inputs
+rustworkx, numpy, scipy, sympy, dill, python-dateutil, stevedore
+, typing-extensions, symengine,
+# Optional inputs
+withOptionalPackages ? true, qiskit-finance, qiskit-machine-learning
+, qiskit-nature, qiskit-optimization, }:
 buildPythonPackage rec {
   pname = "qiskit";
   # NOTE: This version denotes a specific set of subpackages. See https://qiskit.org/documentation/release_notes.html#version-history
@@ -45,17 +24,10 @@ buildPythonPackage rec {
     hash = "sha256-kNjhCxdgXXteVXjFKvItCrlyMGFXKX9HNDtGNTjDvA4=";
   };
 
-  cargoDeps = rustPlatform.importCargoLock {
-    lockFile = "${src}/Cargo.lock";
-  };
+  cargoDeps = rustPlatform.importCargoLock { lockFile = "${src}/Cargo.lock"; };
 
-  nativeBuildInputs = [
-    rustPlatform.cargoSetupHook
-    rustc
-    cargo
-    setuptools
-    setuptools-rust
-  ];
+  nativeBuildInputs =
+    [ rustPlatform.cargoSetupHook rustc cargo setuptools setuptools-rust ];
 
   propagatedBuildInputs = [
     numpy
@@ -77,9 +49,6 @@ buildPythonPackage rec {
     downloadPage = "https://github.com/QISKit/qiskit/releases";
     changelog = "https://qiskit.org/documentation/release_notes.html";
     license = licenses.asl20;
-    maintainers = with maintainers; [
-      drewrisinger
-      pandaman
-    ];
+    maintainers = with maintainers; [ drewrisinger pandaman ];
   };
 }
diff --git a/pkgs/development/python-modules/rustworkx/default.nix b/pkgs/development/python-modules/rustworkx/default.nix
index 2fa64b6d7bc4..d17a4383d3ae 100644
--- a/pkgs/development/python-modules/rustworkx/default.nix
+++ b/pkgs/development/python-modules/rustworkx/default.nix
@@ -1,17 +1,5 @@
-{
-  fetchFromGitHub,
-  buildPythonPackage,
-  cargo,
-  rustPlatform,
-  rustc,
-  setuptools-rust,
-  numpy,
-  fixtures,
-  networkx,
-  testtools,
-  libiconv,
-  stdenv,
-  lib,
+{ fetchFromGitHub, buildPythonPackage, cargo, rustPlatform, rustc
+, setuptools-rust, numpy, fixtures, networkx, testtools, libiconv, stdenv, lib,
 }:
 
 buildPythonPackage rec {
@@ -31,20 +19,13 @@ buildPythonPackage rec {
     hash = "sha256-AgHfCKLna30WERAFGEs8yRxxZHwvLzR+/S+ivwKHXXE=";
   };
 
-  nativeBuildInputs = [
-    setuptools-rust
-    rustPlatform.cargoSetupHook
-    cargo
-    rustc
-  ];
+  nativeBuildInputs =
+    [ setuptools-rust rustPlatform.cargoSetupHook cargo rustc ];
 
-  buildInputs = [ numpy ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
+  buildInputs = [ numpy ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
-  checkInputs = [
-    fixtures
-    networkx
-    testtools
-  ];
+  checkInputs = [ fixtures networkx testtools ];
 
   pythonImportsCheck = [ "rustworkx" ];
 
