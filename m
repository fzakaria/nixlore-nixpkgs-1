From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.mujoco: 3.2.2 -> 3.2.3
Date: Tue, 17 Sep 2024 05:41:14 +0000
Message-ID: <342456.patch.de3d06f344a3@nixpkgs.nixlore.dev>
In-Reply-To: <342456@nixpkgs.nixlore.dev>
References: <342456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342456/commits/de3d06f344a317cf17992bfdb4b9ab7ad4f48b1b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/google-deepmind/mujoco/compare/refs/tags/3.2.2...3.2.3

Changelog: https://github.com/google-deepmind/mujoco/releases/tag/3.2.3
---
 .../python-modules/mujoco/default.nix         | 39 ++++++++++++-------
 1 file changed, 25 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/mujoco/default.nix b/pkgs/development/python-modules/mujoco/default.nix
index b104034ea550..6416d75a3848 100644
--- a/pkgs/development/python-modules/mujoco/default.nix
+++ b/pkgs/development/python-modules/mujoco/default.nix
@@ -1,19 +1,28 @@
 {
-  absl-py,
+  lib,
+  stdenv,
   buildPythonPackage,
+  fetchPypi,
+
+  # nativeBuildInputs
   cmake,
+
+  # build-system
+  setuptools,
+
+  # buildInputs
+  mujoco,
+  pybind11,
+
+  # dependencies
+  absl-py,
   etils,
-  fetchPypi,
   glfw,
-  lib,
-  mujoco,
   numpy,
-  perl,
-  pybind11,
   pyopengl,
+
+  perl,
   python,
-  setuptools,
-  stdenv,
 }:
 
 buildPythonPackage rec {
@@ -28,19 +37,21 @@ buildPythonPackage rec {
   # in the project's CI.
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-HDN6KA2JYDZqad/MybsX1oV/VvXPshb0mi0UBZq47Qs=";
+    hash = "sha256-3WF/QMHARPXff7yTM9MJTTyIYp1OPYYiTly0LeQKaos=";
   };
 
-  nativeBuildInputs = [
-    cmake
-    setuptools
-  ];
+  nativeBuildInputs = [ cmake ];
+
   dontUseCmakeConfigure = true;
+
+  build-system = [ setuptools ];
+
   buildInputs = [
     mujoco
     pybind11
   ];
-  propagatedBuildInputs = [
+
+  dependencies = [
     absl-py
     etils
     glfw
