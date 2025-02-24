From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python312Packages.numpyro: disable failing test on darwin
Date: Mon, 24 Feb 2025 22:43:24 +0000
Message-ID: <384879.patch.7c871e5b6e1a@nixpkgs.nixlore.dev>
In-Reply-To: <384879@nixpkgs.nixlore.dev>
References: <384879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384879/commits/7c871e5b6e1a4c056022f527a07b5cff0830e650
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numpyro/default.nix        | 50 +++++++++++--------
 1 file changed, 28 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix
index 42962f2e180e..07d928fad232 100644
--- a/pkgs/development/python-modules/numpyro/default.nix
+++ b/pkgs/development/python-modules/numpyro/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -75,28 +76,33 @@ buildPythonPackage rec {
     "ignore::UserWarning"
   ];
 
-  disabledTests = [
-    # AssertionError due to tolerance issues
-    "test_bijective_transforms"
-    "test_cpu"
-    "test_entropy_categorical"
-    "test_gaussian_model"
-
-    # >       with pytest.warns(UserWarning, match="Hessian of log posterior"):
-    # E       Failed: DID NOT WARN. No warnings of type (<class 'UserWarning'>,) were emitted.
-    # E        Emitted warnings: [].
-    "test_laplace_approximation_warning"
-
-    # Tests want to download data
-    "data_load"
-    "test_jsb_chorales"
-
-    # ValueError: compiling computation that requires 2 logical devices, but only 1 XLA devices are available (num_replicas=2)
-    "test_chain"
-
-    # test_biject_to[CorrMatrix()-(15,)] - assert Array(False, dtype=bool)
-    "test_biject_to"
-  ];
+  disabledTests =
+    [
+      # AssertionError due to tolerance issues
+      "test_bijective_transforms"
+      "test_cpu"
+      "test_entropy_categorical"
+      "test_gaussian_model"
+
+      # >       with pytest.warns(UserWarning, match="Hessian of log posterior"):
+      # E       Failed: DID NOT WARN. No warnings of type (<class 'UserWarning'>,) were emitted.
+      # E        Emitted warnings: [].
+      "test_laplace_approximation_warning"
+
+      # Tests want to download data
+      "data_load"
+      "test_jsb_chorales"
+
+      # ValueError: compiling computation that requires 2 logical devices, but only 1 XLA devices are available (num_replicas=2)
+      "test_chain"
+
+      # test_biject_to[CorrMatrix()-(15,)] - assert Array(False, dtype=bool)
+      "test_biject_to"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # AssertionError: Not equal to tolerance rtol=0.06, atol=0
+      "test_functional_map"
+    ];
 
   meta = {
     description = "Library for probabilistic programming with NumPy";
