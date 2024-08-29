From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.minari: 0.4.3 -> 0.5.0
Date: Thu, 29 Aug 2024 14:45:17 +0000
Message-ID: <338197.patch.c8daa4dc81bb@nixpkgs.nixlore.dev>
In-Reply-To: <338197@nixpkgs.nixlore.dev>
References: <338197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338197/commits/c8daa4dc81bbffa31eb07a1f9a259cc2fa9351fe
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Farama-Foundation/Minari/compare/refs/tags/v0.4.3...v0.5.0

Changelog: https://github.com/Farama-Foundation/Minari/releases/tag/v0.5.0
---
 .../python-modules/minari/default.nix         | 68 ++++++++++++-------
 1 file changed, 43 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/minari/default.nix b/pkgs/development/python-modules/minari/default.nix
index fdf38918ff33..dd6373a58c56 100644
--- a/pkgs/development/python-modules/minari/default.nix
+++ b/pkgs/development/python-modules/minari/default.nix
@@ -3,28 +3,34 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
-  wheel,
-  google-cloud-storage,
+
+  # dependencies
   gymnasium,
-  h5py,
   numpy,
   packaging,
-  portion,
-  rich,
-  tqdm,
   typer,
   typing-extensions,
-  imageio,
-  nbmake,
+
+  # optional-dependencies
+  pyarrow,
+  jax,
+  google-cloud-storage,
+  tqdm,
+  h5py,
+  mktestdocs,
   pytest,
-  pytest-markdown-docs,
+
+  # tests
+  jaxlib,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "minari";
-  version = "0.4.3";
+  version = "0.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -33,40 +39,52 @@ buildPythonPackage rec {
     owner = "Farama-Foundation";
     repo = "Minari";
     rev = "refs/tags/v${version}";
-    hash = "sha256-DwuANo0PCb2pPTVST8EwuJHe5HKRV8JIpFBpSqoJNh8=";
+    hash = "sha256-SVt93d0GbCxeZXhh5vMPvnsBAeJAfGWNceFi0W9RgeM=";
   };
 
   build-system = [
     setuptools
-    wheel
   ];
 
   dependencies = [
-    google-cloud-storage
     gymnasium
-    h5py
     numpy
     packaging
-    portion
-    rich
-    tqdm
     typer
     typing-extensions
   ];
 
-  passthru.optional-dependencies = {
+  optional-dependencies = {
+    arrow = [ pyarrow ];
+    create = [ jax ];
+    gcs = [
+      google-cloud-storage
+      tqdm
+    ];
+    hdf5 = [ h5py ];
     testing = [
       # gymnasium-robotics
-      imageio
-      nbmake
+      mktestdocs
       pytest
-      pytest-markdown-docs
     ];
   };
 
   pythonImportsCheck = [ "minari" ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    jaxlib
+    pytestCheckHook
+  ] ++ lib.flatten (lib.attrValues optional-dependencies);
+
+  disabledTests = [
+    # Require internet access
+    "test_download_namespace_dataset"
+    "test_download_namespace_metadata"
+    "test_markdown"
+
+    # Attempts at installing minari using pip (impossible in the sandbox)
+    "test_readme"
+  ];
 
   disabledTestPaths = [
     # Require internet access
@@ -74,15 +92,15 @@ buildPythonPackage rec {
     "tests/test_cli.py"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Standard format for offline reinforcement learning datasets, with popular reference datasets and related utilities";
     homepage = "https://github.com/Farama-Foundation/Minari";
     changelog = "https://github.com/Farama-Foundation/Minari/releases/tag/v${version}";
-    license = with licenses; [
+    license = with lib.licenses; [
       asl20
       mit
     ];
-    maintainers = with maintainers; [ GaetanLepage ];
+    maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "minari";
   };
 }
