From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python311Packages.line-profiler: rename from line_profiler
Date: Fri, 03 Nov 2023 16:11:00 +0000
Message-ID: <265256.patch.dad24c0a0d1d@nixpkgs.nixlore.dev>
In-Reply-To: <265256@nixpkgs.nixlore.dev>
References: <265256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265256/commits/dad24c0a0d1dca5d56ea10c5f02dd80811e7e359
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/line-profiler/default.nix  | 62 +++++++++++++++++++
 .../python-modules/line_profiler/default.nix  | 62 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 64 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/development/python-modules/line-profiler/default.nix
 delete mode 100644 pkgs/development/python-modules/line_profiler/default.nix

diff --git a/pkgs/development/python-modules/line-profiler/default.nix b/pkgs/development/python-modules/line-profiler/default.nix
new file mode 100644
index 000000000000..d929b5e214bf
--- /dev/null
+++ b/pkgs/development/python-modules/line-profiler/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, cython
+, isPyPy
+, ipython
+, python
+, scikit-build
+, cmake
+, pythonOlder
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "line-profiler";
+  version = "4.0.2";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.6" || isPyPy;
+
+  src = fetchPypi {
+    pname = "line_profiler";
+    inherit version;
+    hash = "sha256-JejJ1CSNxIkFgBhR/4p1ucdIJ6CHHRGNEQTY5D1/sPw=";
+  };
+
+  nativeBuildInputs = [
+    cython
+    cmake
+    scikit-build
+  ];
+
+  propagatedBuildInputs = [
+    ipython
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  preBuild = ''
+    rm -f _line_profiler.c
+  '';
+
+  checkPhase = ''
+    PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH cd tests && ${python.interpreter} -m unittest discover -s .
+  '';
+
+  pythonImportsCheck = [
+    "line_profiler"
+  ];
+
+  meta = with lib; {
+    description = "Line-by-line profiler";
+    homepage = "https://github.com/pyutils/line_profiler";
+    changelog = "https://github.com/pyutils/line_profiler/blob/v${version}/CHANGELOG.rst";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ fridh ];
+  };
+}
diff --git a/pkgs/development/python-modules/line_profiler/default.nix b/pkgs/development/python-modules/line_profiler/default.nix
deleted file mode 100644
index d929b5e214bf..000000000000
--- a/pkgs/development/python-modules/line_profiler/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, cython
-, isPyPy
-, ipython
-, python
-, scikit-build
-, cmake
-, pythonOlder
-, pytestCheckHook
-}:
-
-buildPythonPackage rec {
-  pname = "line-profiler";
-  version = "4.0.2";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.6" || isPyPy;
-
-  src = fetchPypi {
-    pname = "line_profiler";
-    inherit version;
-    hash = "sha256-JejJ1CSNxIkFgBhR/4p1ucdIJ6CHHRGNEQTY5D1/sPw=";
-  };
-
-  nativeBuildInputs = [
-    cython
-    cmake
-    scikit-build
-  ];
-
-  propagatedBuildInputs = [
-    ipython
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  dontUseCmakeConfigure = true;
-
-  preBuild = ''
-    rm -f _line_profiler.c
-  '';
-
-  checkPhase = ''
-    PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH cd tests && ${python.interpreter} -m unittest discover -s .
-  '';
-
-  pythonImportsCheck = [
-    "line_profiler"
-  ];
-
-  meta = with lib; {
-    description = "Line-by-line profiler";
-    homepage = "https://github.com/pyutils/line_profiler";
-    changelog = "https://github.com/pyutils/line_profiler/blob/v${version}/CHANGELOG.rst";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ fridh ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 00f517bc5788..9d7c3d8f4d5b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -218,6 +218,7 @@ mapAliases ({
   lammps-cython = throw "lammps-cython no longer builds and is unmaintained"; # added 2021-07-04
   lazy_imports = lazy-imports; # added 2023-10-13
   lektor = throw "lektor has been promoted to a top-level attribute"; # added 2023-08-01
+  line_profiler = line-profiler; # added 2023-11-04
   logilab_astng = throw "logilab-astng has not been released since 2013 and is unmaintained"; # added 2022-11-29
   logilab_common = logilab-common; # added 2022-11-21
   loo-py = loopy; # added 2022-05-03
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 228cabf855d1..64b2d5c2ead0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6318,7 +6318,7 @@ self: super: with self; {
 
   lineedit = callPackage ../development/python-modules/lineedit { };
 
-  line_profiler = callPackage ../development/python-modules/line_profiler { };
+  line-profiler = callPackage ../development/python-modules/line-profiler { };
 
   linetable = callPackage ../development/python-modules/linetable { };
 
