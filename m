From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dm-haiku: cleanup & disable on python 3.13
Date: Tue, 25 Feb 2025 17:25:20 +0000
Message-ID: <385066.patch.2cb66465f389@nixpkgs.nixlore.dev>
In-Reply-To: <385066@nixpkgs.nixlore.dev>
References: <385066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385066/commits/2cb66465f389a21c5d6fcc9876ac722846926b16
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dm-haiku/default.nix       | 22 ++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/dm-haiku/default.nix b/pkgs/development/python-modules/dm-haiku/default.nix
index 96fbd446ecb4..5ea929f8570e 100644
--- a/pkgs/development/python-modules/dm-haiku/default.nix
+++ b/pkgs/development/python-modules/dm-haiku/default.nix
@@ -1,16 +1,25 @@
 {
   lib,
   buildPythonPackage,
+  pythonAtLeast,
   fetchFromGitHub,
   fetchpatch,
+
+  # build-system
   setuptools,
+
+  # dependencies
   absl-py,
-  flax,
-  jax,
   jaxlib,
   jmp,
   numpy,
   tabulate,
+
+  # optional-dependencies
+  jax,
+  flax,
+
+  # tests
   pytest-xdist,
   pytestCheckHook,
   bsuite,
@@ -30,6 +39,9 @@ let
     version = "0.0.13";
     pyproject = true;
 
+    # ImportError: `haiku.experimental.flax` features require `flax` to be installed.
+    disabled = pythonAtLeast "3.13";
+
     src = fetchFromGitHub {
       owner = "deepmind";
       repo = "dm-haiku";
@@ -117,11 +129,11 @@ let
       dontInstall = true;
     });
 
-    meta = with lib; {
+    meta = {
       description = "Haiku is a simple neural network library for JAX developed by some of the authors of Sonnet";
       homepage = "https://github.com/deepmind/dm-haiku";
-      license = licenses.asl20;
-      maintainers = with maintainers; [ ndl ];
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [ ndl ];
     };
   };
 in
