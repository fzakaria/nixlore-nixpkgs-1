From: "SomeoneSerge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faiss: mv test.pytest to python3Packages.test, fix eval
Date: Sun, 28 Jul 2024 16:53:33 +0000
Message-ID: <330687.patch.670ac5606ce2@nixpkgs.nixlore.dev>
In-Reply-To: <330687@nixpkgs.nixlore.dev>
References: <330687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330687/commits/670ac5606ce26f56a46f2b63f54a9e59b13f4f6a
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/faiss/default.nix  |  4 +-
 .../libraries/science/math/faiss/tests.nix    | 37 -----------------
 .../python-modules/faiss/default.nix          |  9 +++++
 .../python-modules/faiss/pytest.nix           | 40 +++++++++++++++++++
 4 files changed, 52 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/development/libraries/science/math/faiss/tests.nix
 create mode 100644 pkgs/development/python-modules/faiss/pytest.nix

diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
index 5ef390b2e1ff..9d0dea3ff6a1 100644
--- a/pkgs/development/libraries/science/math/faiss/default.nix
+++ b/pkgs/development/libraries/science/math/faiss/default.nix
@@ -137,7 +137,9 @@ stdenv.mkDerivation {
           ''
             demo_ivfpq_indexing && touch $out
           '';
-    } // lib.optionalAttrs pythonSupport { pytest = pythonPackages.callPackage ./tests.nix { }; };
+      pythonFaiss = pythonPackages.faiss;
+      pytest = pythonPackages.faiss.tests.pytest;
+    };
   };
 
   meta = with lib; {
diff --git a/pkgs/development/libraries/science/math/faiss/tests.nix b/pkgs/development/libraries/science/math/faiss/tests.nix
deleted file mode 100644
index 858a980bfeaf..000000000000
--- a/pkgs/development/libraries/science/math/faiss/tests.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib
-, buildPythonPackage
-, faiss
-, scipy
-, pytestCheckHook
-}:
-
-assert faiss.pythonSupport;
-
-buildPythonPackage {
-  pname = "faiss-pytest-suite";
-  inherit (faiss) version;
-
-  format = "other";
-
-  src = "${faiss.src}/tests";
-
-  dontBuild = true;
-  dontInstall = true;
-
-  # Tests that need GPUs and would fail in the sandbox
-  disabledTestPaths = lib.optionals faiss.cudaSupport [
-    "test_contrib.py"
-  ];
-
-  disabledTests = [
-    # https://github.com/facebookresearch/faiss/issues/2836
-    "test_update_codebooks_with_double"
-  ];
-
-  nativeCheckInputs = [
-    faiss
-    pytestCheckHook
-    scipy
-  ] ++
-  faiss.extra-requires.all;
-}
diff --git a/pkgs/development/python-modules/faiss/default.nix b/pkgs/development/python-modules/faiss/default.nix
index 06ff4a4563ee..f6eee8cc5e32 100644
--- a/pkgs/development/python-modules/faiss/default.nix
+++ b/pkgs/development/python-modules/faiss/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  callPackage,
   faiss-build,
   numpy,
   packaging,
@@ -39,6 +40,14 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "faiss" ];
 
+  passthru = {
+    inherit (faiss-build) cudaSupport cudaPackages pythonSupport;
+
+    tests = {
+      pytest = callPackage ./pytest.nix { inherit faiss-build; };
+    };
+  };
+
   meta = lib.pipe (faiss-build.meta or { }) [
     (lib.flip builtins.removeAttrs [ "mainProgram" ])
     (m: m // { description = "Bindings for faiss, the similarity search library"; })
diff --git a/pkgs/development/python-modules/faiss/pytest.nix b/pkgs/development/python-modules/faiss/pytest.nix
new file mode 100644
index 000000000000..b90ee9c244c6
--- /dev/null
+++ b/pkgs/development/python-modules/faiss/pytest.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  faiss,
+  faiss-build,
+  scipy,
+  pytestCheckHook,
+}:
+
+assert faiss.pythonSupport;
+
+buildPythonPackage {
+  pname = "faiss-pytest-suite";
+  inherit (faiss) version;
+
+  format = "other";
+
+  src = "${faiss-build.src}/tests";
+
+  dontBuild = true;
+  dontInstall = true;
+
+  # Tests that need GPUs and would fail in the sandbox
+  disabledTestPaths = lib.optionals faiss.cudaSupport [ "test_contrib.py" ];
+
+  disabledTests = [
+    # https://github.com/facebookresearch/faiss/issues/2836
+    "test_update_codebooks_with_double"
+  ];
+
+  nativeCheckInputs = [
+    faiss
+    pytestCheckHook
+    scipy
+  ];
+
+  meta = faiss.meta // {
+    description = "Faiss test suite";
+  };
+}
