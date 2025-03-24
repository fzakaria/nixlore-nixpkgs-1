From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.docling: skip failing tests on darwin
Date: Mon, 24 Mar 2025 21:46:58 +0000
Message-ID: <392882.patch.e05c24f19f11@nixpkgs.nixlore.dev>
In-Reply-To: <392882@nixpkgs.nixlore.dev>
References: <392882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392882/commits/e05c24f19f11bb03d049949b10cea3120fc22ef9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docling/default.nix        | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/development/python-modules/docling/default.nix b/pkgs/development/python-modules/docling/default.nix
index 21df13d97842..9e792da7e8de 100644
--- a/pkgs/development/python-modules/docling/default.nix
+++ b/pkgs/development/python-modules/docling/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -160,6 +161,25 @@ buildPythonPackage rec {
     "test_e2e_valid_csv_conversions"
   ];
 
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # No module named 'torch._C._distributed_c10d'; 'torch._C' is not a package
+    "tests/test_backend_csv.py"
+    "tests/test_backend_html.py"
+    "tests/test_backend_jats.py"
+    "tests/test_backend_msexcel.py"
+    "tests/test_backend_msword.py"
+    "tests/test_backend_pptx.py"
+    "tests/test_cli.py"
+    "tests/test_code_formula.py"
+    "tests/test_document_picture_classifier.py"
+    "tests/test_e2e_conversion.py"
+    "tests/test_e2e_ocr_conversion.py"
+    "tests/test_interfaces.py"
+    "tests/test_invalid_input.py"
+    "tests/test_legacy_format_transform.py"
+    "tests/test_options.py"
+  ];
+
   meta = {
     description = "Get your documents ready for gen AI";
     homepage = "https://github.com/DS4SD/docling";
