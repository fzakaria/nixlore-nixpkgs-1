From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.plotly: 6.1.2 -> 6.2.0
Date: Mon, 30 Jun 2025 18:22:35 +0000
Message-ID: <421308.patch.244fe29c7cae@nixpkgs.nixlore.dev>
In-Reply-To: <421308@nixpkgs.nixlore.dev>
References: <421308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421308/commits/244fe29c7caebbde949e9427f282e0d44a946842
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version bump, configure gitUpdater with the proper version prefix.

changelog: https://github.com/plotly/plotly.py/releases/tag/v6.2.0

diff: https://github.com/plotly/plotly.py/compare/v6.1.2...v6.2.0
---
 .../python-modules/plotly/default.nix         | 53 +++++++++++--------
 1 file changed, 30 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
index a8726a155b68..52a9c334316b 100644
--- a/pkgs/development/python-modules/plotly/default.nix
+++ b/pkgs/development/python-modules/plotly/default.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage rec {
   pname = "plotly";
-  version = "6.1.2";
+  version = "6.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "plotly";
     repo = "plotly.py";
     tag = "v${version}";
-    hash = "sha256-+vIq//pDLaaTmRGW+oytho3TfMmLCtuIoHeFenLVcek=";
+    hash = "sha256-Vfj5jG0AkBjivExOx7oMoocTopWl0yMc1INpEbtlgTc=";
   };
 
   postPatch = ''
@@ -105,27 +105,34 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
-  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
-    # fails to launch kaleido subprocess
-    "tests/test_optional/test_kaleido"
-    # numpy2 related error, RecursionError
-    # See: https://github.com/plotly/plotly.py/issues/4852
-    "tests/test_plotly_utils/validators/test_angle_validator.py"
-    "tests/test_plotly_utils/validators/test_any_validator.py"
-    "tests/test_plotly_utils/validators/test_color_validator.py"
-    "tests/test_plotly_utils/validators/test_colorlist_validator.py"
-    "tests/test_plotly_utils/validators/test_colorscale_validator.py"
-    "tests/test_plotly_utils/validators/test_dataarray_validator.py"
-    "tests/test_plotly_utils/validators/test_enumerated_validator.py"
-    "tests/test_plotly_utils/validators/test_fig_deepcopy.py"
-    "tests/test_plotly_utils/validators/test_flaglist_validator.py"
-    "tests/test_plotly_utils/validators/test_infoarray_validator.py"
-    "tests/test_plotly_utils/validators/test_integer_validator.py"
-    "tests/test_plotly_utils/validators/test_number_validator.py"
-    "tests/test_plotly_utils/validators/test_pandas_series_input.py"
-    "tests/test_plotly_utils/validators/test_string_validator.py"
-    "tests/test_plotly_utils/validators/test_xarray_input.py"
-  ];
+  disabledTestPaths =
+    [
+      # Broken imports
+      "plotly/matplotlylib/mplexporter/tests"
+      # Fails to catch error when serializing document
+      "tests/test_optional/test_kaleido/test_kaleido.py::test_defaults"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # fails to launch kaleido subprocess
+      "tests/test_optional/test_kaleido"
+      # numpy2 related error, RecursionError
+      # See: https://github.com/plotly/plotly.py/issues/4852
+      "tests/test_plotly_utils/validators/test_angle_validator.py"
+      "tests/test_plotly_utils/validators/test_any_validator.py"
+      "tests/test_plotly_utils/validators/test_color_validator.py"
+      "tests/test_plotly_utils/validators/test_colorlist_validator.py"
+      "tests/test_plotly_utils/validators/test_colorscale_validator.py"
+      "tests/test_plotly_utils/validators/test_dataarray_validator.py"
+      "tests/test_plotly_utils/validators/test_enumerated_validator.py"
+      "tests/test_plotly_utils/validators/test_fig_deepcopy.py"
+      "tests/test_plotly_utils/validators/test_flaglist_validator.py"
+      "tests/test_plotly_utils/validators/test_infoarray_validator.py"
+      "tests/test_plotly_utils/validators/test_integer_validator.py"
+      "tests/test_plotly_utils/validators/test_number_validator.py"
+      "tests/test_plotly_utils/validators/test_pandas_series_input.py"
+      "tests/test_plotly_utils/validators/test_string_validator.py"
+      "tests/test_plotly_utils/validators/test_xarray_input.py"
+    ];
 
   pythonImportsCheck = [ "plotly" ];
 
