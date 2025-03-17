From: "Lach" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.py-build-cmake: init at 0.4.2
Date: Mon, 17 Mar 2025 07:33:38 +0000
Message-ID: <390591.patch.8b5b787c3d50@nixpkgs.nixlore.dev>
In-Reply-To: <390591@nixpkgs.nixlore.dev>
References: <390591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390591/commits/8b5b787c3d504ddafdb194a2e36a92175d1ead9f
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lach <iam@lach.pw>
---
 ...-fix-relax-build-system-dependencies.patch | 52 +++++++++++++++++
 .../python-modules/py-build-cmake/default.nix | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 112 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-build-cmake/0001-fix-relax-build-system-dependencies.patch
 create mode 100644 pkgs/development/python-modules/py-build-cmake/default.nix

diff --git a/pkgs/development/python-modules/py-build-cmake/0001-fix-relax-build-system-dependencies.patch b/pkgs/development/python-modules/py-build-cmake/0001-fix-relax-build-system-dependencies.patch
new file mode 100644
index 000000000000..e13ca29b288a
--- /dev/null
+++ b/pkgs/development/python-modules/py-build-cmake/0001-fix-relax-build-system-dependencies.patch
@@ -0,0 +1,52 @@
+From c46e4db9cf92b41092a3805549aad8b2e5f28987 Mon Sep 17 00:00:00 2001
+From: Lach <iam@lach.pw>
+Date: Sun, 16 Mar 2025 19:39:54 +0100
+Subject: [PATCH] fix: relax build-system dependencies
+
+Signed-off-by: Lach <iam@lach.pw>
+---
+ pyproject.toml | 22 +++++++++++-----------
+ 1 file changed, 11 insertions(+), 11 deletions(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 9413600..7ba178f 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,10 +1,10 @@
+ [build-system]
+ requires = [
+-    "distlib~=0.3.5",
+-    "packaging>=23.2",
+-    "pyproject-metadata~=0.7.1",
+-    "tomli>=1.2.3,<3; python_version < '3.11'",
+-    "lark>=1.1.9,<2",
++    "distlib",
++    "packaging",
++    "pyproject-metadata",
++    "tomli",
++    "lark",
+ ]
+ build-backend = "py_build_cmake.build"
+ backend-path = ["src"]
+@@ -34,12 +34,12 @@ classifiers = [
+     "Operating System :: MacOS",
+ ]
+ dependencies = [
+-    "distlib~=0.3.5",
+-    "packaging>=23.2",
+-    "pyproject-metadata~=0.7.1",
+-    "tomli>=1.2.3,<3; python_version < '3.11'",
+-    "lark>=1.1.9,<2",
+-    "click~=8.1.3",
++    "distlib",
++    "packaging",
++    "pyproject-metadata",
++    "tomli",
++    "lark",
++    "click",
+ ]
+ dynamic = ["version", "description"]
+ 
+-- 
+2.48.1
+
diff --git a/pkgs/development/python-modules/py-build-cmake/default.nix b/pkgs/development/python-modules/py-build-cmake/default.nix
new file mode 100644
index 000000000000..45a677b5c54d
--- /dev/null
+++ b/pkgs/development/python-modules/py-build-cmake/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  pyproject-metadata,
+  setuptools,
+  distlib,
+  packaging,
+  tomli,
+  lark,
+  click,
+}:
+
+let
+  version = "0.4.2";
+
+  build-system = [
+    distlib
+    packaging
+    tomli
+    lark
+
+    setuptools
+    pyproject-metadata
+  ];
+in
+
+buildPythonPackage {
+  inherit version;
+  pname = "py-build-cmake";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "py_build_cmake";
+    hash = "sha256-AzAxm/VJPSldUdYK3rbmb4qx8N3ChPvY0LVAlHjssRE=";
+  };
+
+  patches = [
+    ./0001-fix-relax-build-system-dependencies.patch
+  ];
+
+  inherit build-system;
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = build-system ++ [
+    click
+  ];
+
+  meta = {
+    description = "A modern, PEP 517 compliant build backend for creating Python packages with extensions built using CMake.";
+    homepage = "https://github.com/tttapa/py-build-cmake";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lach ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b97a88a7f24..0869cf928eb0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11749,6 +11749,8 @@ self: super: with self; {
 
   pybtex-docutils = callPackage ../development/python-modules/pybtex-docutils { };
 
+  py-build-cmake = callPackage ../development/python-modules/py-build-cmake { };
+
   pybullet = callPackage ../development/python-modules/pybullet { };
 
   pycairo = callPackage ../development/python-modules/pycairo {
