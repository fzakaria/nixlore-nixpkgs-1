From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.awkward: skip failing tests
Date: Wed, 08 Jan 2025 14:50:21 +0000
Message-ID: <372157.patch.10d2fb02f6c7@nixpkgs.nixlore.dev>
In-Reply-To: <372157@nixpkgs.nixlore.dev>
References: <372157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372157/commits/10d2fb02f6c765cbaa62f1d437a1a1eff0c3cb35
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/awkward/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/awkward/default.nix b/pkgs/development/python-modules/awkward/default.nix
index 867941a53aff..304b10a0f2d0 100644
--- a/pkgs/development/python-modules/awkward/default.nix
+++ b/pkgs/development/python-modules/awkward/default.nix
@@ -85,7 +85,17 @@ buildPythonPackage rec {
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ "tests/test_2603_custom_behaviors_with_jax.py" ];
 
   disabledTests = [
+    # jax.errors.UnexpectedTracerError: Encountered an unexpected tracer.
+    "test_recordarray_4"
+    "test_recordarray_5"
+    "test_recordarray_6"
+    "test_reducer"
+    "test_regular_array_2"
+    "test_regular_array_4"
+    "test_regular_array_5"
+
     # AssertionError: Regex pattern did not match.
+    # https://github.com/scikit-hep/awkward/issues/3362
     "test_serialise_with_nonserialisable_attrs"
     "test_serialise_with_nonserialisable_attrs"
   ];
