From: "comavius" <comavius@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Pacakges: qiskit: run nixfmt-rfc-style
Date: Thu, 24 Oct 2024 13:23:34 +0000
Message-ID: <350943.patch.941f8a4f622a@nixpkgs.nixlore.dev>
In-Reply-To: <350943@nixpkgs.nixlore.dev>
References: <350943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350943/commits/941f8a4f622ac9f7d9a793e749ffce9f09a4f71c
X-GitHub-Login: comavius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qiskit/default.nix         | 52 ++++++++++++++-----
 .../python-modules/rustworkx/default.nix      | 33 +++++++++---
 2 files changed, 66 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
index 1be76b36ff5a..5e031defc070 100644
--- a/pkgs/development/python-modules/qiskit/default.nix
+++ b/pkgs/development/python-modules/qiskit/default.nix
@@ -1,14 +1,34 @@
-{ lib, pythonOlder, pythonAtLeast, buildPythonPackage, fetchFromGitHub,
+{
+  lib,
+  pythonOlder,
+  pythonAtLeast,
+  buildPythonPackage,
+  fetchFromGitHub,
 
-# build-system
-setuptools, setuptools-rust, rustPlatform, rustc, cargo,
+  # build-system
+  setuptools,
+  setuptools-rust,
+  rustPlatform,
+  rustc,
+  cargo,
 
-# Python Inputs
-rustworkx, numpy, scipy, sympy, dill, python-dateutil, stevedore
-, typing-extensions, symengine,
-# Optional inputs
-withOptionalPackages ? true, qiskit-finance, qiskit-machine-learning
-, qiskit-nature, qiskit-optimization, }:
+  # Python Inputs
+  rustworkx,
+  numpy,
+  scipy,
+  sympy,
+  dill,
+  python-dateutil,
+  stevedore,
+  typing-extensions,
+  symengine,
+  # Optional inputs
+  withOptionalPackages ? true,
+  qiskit-finance,
+  qiskit-machine-learning,
+  qiskit-nature,
+  qiskit-optimization,
+}:
 buildPythonPackage rec {
   pname = "qiskit";
   # NOTE: This version denotes a specific set of subpackages. See https://qiskit.org/documentation/release_notes.html#version-history
@@ -26,8 +46,13 @@ buildPythonPackage rec {
 
   cargoDeps = rustPlatform.importCargoLock { lockFile = "${src}/Cargo.lock"; };
 
-  nativeBuildInputs =
-    [ rustPlatform.cargoSetupHook rustc cargo setuptools setuptools-rust ];
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustc
+    cargo
+    setuptools
+    setuptools-rust
+  ];
 
   propagatedBuildInputs = [
     numpy
@@ -49,6 +74,9 @@ buildPythonPackage rec {
     downloadPage = "https://github.com/QISKit/qiskit/releases";
     changelog = "https://qiskit.org/documentation/release_notes.html";
     license = licenses.asl20;
-    maintainers = with maintainers; [ drewrisinger pandaman ];
+    maintainers = with maintainers; [
+      drewrisinger
+      pandaman
+    ];
   };
 }
diff --git a/pkgs/development/python-modules/rustworkx/default.nix b/pkgs/development/python-modules/rustworkx/default.nix
index d17a4383d3ae..2fa64b6d7bc4 100644
--- a/pkgs/development/python-modules/rustworkx/default.nix
+++ b/pkgs/development/python-modules/rustworkx/default.nix
@@ -1,5 +1,17 @@
-{ fetchFromGitHub, buildPythonPackage, cargo, rustPlatform, rustc
-, setuptools-rust, numpy, fixtures, networkx, testtools, libiconv, stdenv, lib,
+{
+  fetchFromGitHub,
+  buildPythonPackage,
+  cargo,
+  rustPlatform,
+  rustc,
+  setuptools-rust,
+  numpy,
+  fixtures,
+  networkx,
+  testtools,
+  libiconv,
+  stdenv,
+  lib,
 }:
 
 buildPythonPackage rec {
@@ -19,13 +31,20 @@ buildPythonPackage rec {
     hash = "sha256-AgHfCKLna30WERAFGEs8yRxxZHwvLzR+/S+ivwKHXXE=";
   };
 
-  nativeBuildInputs =
-    [ setuptools-rust rustPlatform.cargoSetupHook cargo rustc ];
+  nativeBuildInputs = [
+    setuptools-rust
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+  ];
 
-  buildInputs = [ numpy ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
+  buildInputs = [ numpy ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
-  checkInputs = [ fixtures networkx testtools ];
+  checkInputs = [
+    fixtures
+    networkx
+    testtools
+  ];
 
   pythonImportsCheck = [ "rustworkx" ];
 
