From: =?utf-8?q?Laure=CE=B7t?= <laurent.git@fainsin.bzh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colour-science: init at 0.4.6
Date: Sun, 14 Jan 2024 15:48:50 +0000
Message-ID: <280956.patch.f57220bf396b@nixpkgs.nixlore.dev>
In-Reply-To: <280956@nixpkgs.nixlore.dev>
References: <280956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280956/commits/f57220bf396b1f249a71277b68cbbb3dffa4881f
X-GitHub-Login: Laurent2916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/colour-science/default.nix | 108 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 110 insertions(+)
 create mode 100644 pkgs/development/python-modules/colour-science/default.nix

diff --git a/pkgs/development/python-modules/colour-science/default.nix b/pkgs/development/python-modules/colour-science/default.nix
new file mode 100644
index 000000000000..08cbb463cd38
--- /dev/null
+++ b/pkgs/development/python-modules/colour-science/default.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pythonOlder,
+  opencolorio,
+  hatchling,
+  imageio,
+  numpy,
+  scipy,
+  typing-extensions,
+  pytestCheckHook,
+  pytest-xdist,
+  trimesh,
+  pydot,
+  matplotlib,
+  networkx,
+  pandas,
+  tqdm,
+  xxhash,
+}:
+buildPythonPackage rec {
+  pname = "colour-science";
+  version = "0.4.6";
+  pyproject = true;
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "colour-science";
+    repo = "colour";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-kjJc6D4jhvAJh6rIVvKO2bw++K3XlfjD4Djav6778lk=";
+  };
+
+  nativeBuildInputs = [
+    hatchling
+  ];
+
+  propagatedBuildInputs = [
+    imageio
+    numpy
+    scipy
+    typing-extensions
+  ];
+
+  passthru.optional-dependencies = {
+    optional = [
+      matplotlib
+      networkx
+      opencolorio
+      pandas
+      pydot
+      tqdm
+      xxhash
+    ];
+    # docs = [
+    #   # biblib-simple # not available in nixpkgs
+    #   pydata-sphinx-theme
+    #   restructuredtext-lint
+    #   sphinx
+    #   sphinxcontrib-bibtex
+    # ];
+    meshing = [
+      trimesh
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-xdist
+  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
+
+  disabledTests = [
+    # slow tests, supposing math is correct and tested upstream
+    "test_fairchild1990"
+    "test_jakob2019"
+    "test_kang2002"
+    "test_macadam_limits"
+    "test_mallett2019"
+    "test_meng2015"
+    "test_munsell"
+    "test_ohno2013"
+    "test_osa_ucs"
+    "test_otsu2018"
+    "test_pointer_gamut"
+    "test_rayleigh"
+    "test_rgb"
+    "test_robertson1968"
+    # not working, problems reading/writing exr files
+    "test_write_image_Imageio"
+    "test_read_image_Imageio"
+    "test_read_image"
+    "test_write_image"
+    # not working, uses numpy>2 stuff
+    "test_machado2009"
+    "test_photometry"
+  ];
+
+  pythonImportsCheck = [ "colour" ];
+
+  meta = {
+    description = "Algorithms and datasets for colour science";
+    homepage = "https://github.com/colour-science/colour";
+    changelog = "https://github.com/colour-science/colour/releases/tag/v${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ laurent-f1z1 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 75ce887ee4f7..53647f87a146 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2490,6 +2490,8 @@ self: super: with self; {
 
   colour = callPackage ../development/python-modules/colour { };
 
+  colour-science = callPackage ../development/python-modules/colour-science { };
+
   colout = callPackage ../development/python-modules/colout { };
 
   cometblue-lite = callPackage ../development/python-modules/cometblue-lite { };
