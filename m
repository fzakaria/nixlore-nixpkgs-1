From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.camelot: enable tests and fix runtime error
Date: Fri, 10 Nov 2023 16:21:21 +0000
Message-ID: <266696.patch.37c1b864ba24@nixpkgs.nixlore.dev>
In-Reply-To: <266696@nixpkgs.nixlore.dev>
References: <266696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266696/commits/37c1b864ba24341bfe046fedb056c40f93beba69
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/camelot/default.nix        | 97 +++++++++++++++----
 1 file changed, 80 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/camelot/default.nix b/pkgs/development/python-modules/camelot/default.nix
index 392bdf9a7ec8..4ee06a6421a8 100644
--- a/pkgs/development/python-modules/camelot/default.nix
+++ b/pkgs/development/python-modules/camelot/default.nix
@@ -1,19 +1,23 @@
 { lib
-, stdenv
 , buildPythonPackage
-, chardet
-, openpyxl
-, charset-normalizer
-, fetchPypi
+, fetchFromGitHub
 , fetchpatch
 , pythonOlder
-, pandas
-, tabulate
+, setuptools
+, chardet
 , click
+, numpy
+, openpyxl
+, pandas
 , pdfminer-six
 , pypdf
+, tabulate
+, ghostscript
+, matplotlib
 , opencv4
-, setuptools
+, pytest-mpl
+, pytest-xdist
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -23,26 +27,85 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-l6fZBtaF5AWaSlSaY646UfCrcqPIJlV/hEPGWhGB3+Y=";
+  src = fetchFromGitHub {
+    owner = "camelot-dev";
+    repo = "camelot";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-vR/oX3t2npPTrd7RM1GiZwryp88dlJ0fzSgPS36/QXw=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "pandas_2-compatibility.patch";
+      url = "https://github.com/camelot-dev/camelot/commit/44b4e6846ffda916b288d81f4e700dbb9e0e9ca9.patch";
+      hash = "sha256-voHUXgdGbGfnUsfKPfG2tXedljrZwVk4ru9yuyXIZK8=";
+    })
+  ];
+
+  # the exception is thrown because ctypes.util.find_library() is used to find the ghostscript,
+  # but we don't need that exception
+  postPatch = ''
+    substituteInPlace camelot/backends/ghostscript_backend.py \
+      --replace "if not self.installed():" "if False:"
+  '';
+
   nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [
-    charset-normalizer
     chardet
-    pandas
-    tabulate
     click
-    pdfminer-six
+    numpy
     openpyxl
+    pandas
+    pdfminer-six
     pypdf
-    opencv4
+    tabulate
+    # it is an optional-dependencies, but necessary for minimal usage
+  ] ++ passthru.optional-dependencies.base;
+
+  passthru.optional-dependencies = {
+    all = passthru.optional-dependencies.base ++ passthru.optional-dependencies.plot;
+    base = [
+      ghostscript
+      opencv4
+      # it is very wired to deal with a vendor poppler
+      # also, it is an alternative backend to ghostscript, so there is no significant problem without it
+      # pdftopng
+    ];
+    plot = [
+      matplotlib
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytest-mpl
+    pytest-xdist
+    pytestCheckHook
   ];
 
-  doCheck = false;
+  preCheck = ''
+    substituteInPlace setup.cfg \
+      --replace "--cov-config .coveragerc --cov-report term --cov-report xml --cov=camelot" ""
+  '';
+
+  disabledTests = [
+    # touch the network
+    "test_pages_poppler"
+    "test_repr_poppler"
+    "test_url_poppler"
+    "test_pages_ghostscript"
+    "test_url_ghostscript"
+
+    # require pdftopng
+    "test_grid_plot_poppler"
+    "test_lattice_contour_plot_poppler"
+    "test_joint_plot_poppler"
+    "test_line_plot_poppler"
+
+    # flaky tests that fail because of noise in the image
+    "test_joint_plot_ghostscript"
+    "test_lattice_contour_plot_ghostscript"
+  ];
 
   pythonImportsCheck = [
     "camelot"
