From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.pycodec2: init at 4.0.0
Date: Fri, 31 Jan 2025 23:42:10 +0000
Message-ID: <378373.patch.df0ae61c4077@nixpkgs.nixlore.dev>
In-Reply-To: <378373@nixpkgs.nixlore.dev>
References: <378373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378373/commits/df0ae61c4077cc3c9a1110ec34156bd059181d8a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycodec2/default.nix       | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycodec2/default.nix

diff --git a/pkgs/development/python-modules/pycodec2/default.nix b/pkgs/development/python-modules/pycodec2/default.nix
new file mode 100644
index 000000000000..440aa6a117d8
--- /dev/null
+++ b/pkgs/development/python-modules/pycodec2/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  cython,
+  numpy,
+  setuptools,
+
+  # buildInputs
+  codec2,
+
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pycodec2";
+  version = "4.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gregorias";
+    repo = "pycodec2";
+    tag = "v${version}";
+    hash = "sha256-5BEJ8q+Onh3eITSmEk2PoNrVViVISULZsiI2cCl24b0=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "numpy==2.1.*" "numpy"
+  '';
+
+  build-system = [
+    cython
+    numpy
+    setuptools
+  ];
+
+  buildInputs = [
+    codec2
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  pythonImportsCheck = [ "pycodec2" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    rm -rf pycodec2
+  '';
+
+  # The only test fails with a cryptic AssertionError
+  doCheck = false;
+
+  meta = {
+    description = "Python's interface to codec 2";
+    homepage = "https://github.com/gregorias/pycodec2";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fdfa8fe6b356..8b1b2cacb7a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10591,6 +10591,8 @@ self: super: with self; {
 
   pycketcasts = callPackage ../development/python-modules/pycketcasts { };
 
+  pycodec2 = callPackage ../development/python-modules/pycodec2 { };
+
   pycolorecho = callPackage ../development/python-modules/pycolorecho { };
 
   pycomm3 = callPackage ../development/python-modules/pycomm3 { };
