From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.glumpy: init at v1.2.1
Date: Tue, 03 Dec 2024 16:35:25 +0000
Message-ID: <361486.patch.32ff02a685f0@nixpkgs.nixlore.dev>
In-Reply-To: <361486@nixpkgs.nixlore.dev>
References: <361486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361486/commits/32ff02a685f0dd52103d13dd2efce4132ff54202
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/glumpy/default.nix         | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/glumpy/default.nix

diff --git a/pkgs/development/python-modules/glumpy/default.nix b/pkgs/development/python-modules/glumpy/default.nix
new file mode 100644
index 000000000000..c8edc0d5debb
--- /dev/null
+++ b/pkgs/development/python-modules/glumpy/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  #pytestCheckHook,
+  setuptools,
+  cython,
+  freetype,
+  numpy,
+  pyopengl,
+  triangle,
+}:
+
+buildPythonPackage rec {
+  pname = "glumpy";
+  version = "1.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "glumpy";
+    repo = "glumpy";
+    rev = "v${version}";
+    hash = "sha256-SX1px2vsv2tkq1Uu5KWml60LtC1/zHN6hephU1mDYYs=";
+  };
+
+  postPatch = ''
+    # don't fetch dependencies at build time
+    substituteInPlace setup.py --replace-fail \
+      "dist.Distribution().fetch_build_eggs(['Cython>=0.15.1', 'numpy>=1.20'])" \
+      ""
+
+    # provide path to libfreetype.so.6
+    substituteInPlace glumpy/ext/freetype/__init__.py --replace-fail \
+      "ctypes.util.find_library('freetype')" \
+      "'${lib.getLib freetype}/lib/libfreetype.so.6'"
+  '';
+
+  propagatedBuildInputs = [
+    freetype
+  ];
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+    pyopengl
+    triangle
+  ];
+
+  # TODO:
+  # > ================== 60 failed, 57 passed, 33 warnings in 1.21s ==================
+  #nativeCheckInputs = [
+    #pytestCheckHook
+  #];
+  #pytestFlagsArray = [
+    ## Import Error. This is probably fixable.
+    #"--ignore=glumpy/gloo/tests/test_buffer.py"
+  #];
+  pythonImportsCheck = [
+    "glumpy"
+  ];
+
+  meta = {
+    description = "Python+Numpy+OpenGL: fast, scalable and beautiful scientific visualization";
+    homepage = "https://github.com/glumpy/glumpy";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 76df60f27c01..b694fa283195 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4842,6 +4842,8 @@ self: super: with self; {
 
   openstep-plist = callPackage ../development/python-modules/openstep-plist { };
 
+  glumpy = callPackage ../development/python-modules/glumpy { };
+
   glyphsets = callPackage ../development/python-modules/glyphsets { };
 
   glyphslib = callPackage ../development/python-modules/glyphslib { };
