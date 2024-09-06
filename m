From: "Philipp Middendorf" <philipp.middendorf@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.fabio: init at 24.4.0
Date: Fri, 06 Sep 2024 06:39:04 +0000
Message-ID: <340000.patch.d887275508bb@nixpkgs.nixlore.dev>
In-Reply-To: <340000@nixpkgs.nixlore.dev>
References: <340000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340000/commits/d887275508bb007eae55af93fa30a64a0ef4f1f3
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fabio/default.nix          | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/fabio/default.nix

diff --git a/pkgs/development/python-modules/fabio/default.nix b/pkgs/development/python-modules/fabio/default.nix
new file mode 100644
index 000000000000..8692d8a3c3da
--- /dev/null
+++ b/pkgs/development/python-modules/fabio/default.nix
@@ -0,0 +1,58 @@
+{
+  buildPythonPackage,
+  ninja,
+  fetchPypi,
+  meson,
+  lib,
+  cython,
+  meson-python,
+  numpy,
+  lxml,
+  h5py,
+  hdf5plugin,
+  pillow,
+  tomli,
+}:
+
+buildPythonPackage rec {
+  pname = "fabio";
+  version = "2024.4.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-NPVxu4sZ7hIvrHrh1iRakraa5fj1cUnH259tTDByRNc=";
+  };
+
+  pythonImportsCheck = [ "fabio" ];
+
+  nativeBuildInputs = [
+    meson
+    cython
+    meson-python
+    ninja
+  ];
+
+  # While building, it tries to run version.py, which has a #!/usr/bin/env python3 shebang
+  postPatch = ''
+    patchShebangs --build version.py
+  '';
+
+  dependencies = [
+    numpy
+    lxml
+    h5py
+    hdf5plugin
+    pillow
+    tomli
+  ];
+
+  meta = {
+    changelog = "https://github.com/silx-kit/fabio/blob/main/doc/source/Changelog.rst";
+    description = "I/O library for images produced by 2D X-ray detector";
+    homepage = "https://github.com/silx-kit/fabio";
+    license = [ lib.licenses.mit ];
+    maintainers = [ lib.maintainers.pmiddend ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9c7f57b1fc1f..38513a14cdf7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4345,6 +4345,8 @@ self: super: with self; {
 
   f90nml = callPackage ../development/python-modules/f90nml { };
 
+  fabio = callPackage ../development/python-modules/fabio { };
+
   fabric = callPackage ../development/python-modules/fabric { };
 
   faadelays = callPackage ../development/python-modules/faadelays { };
