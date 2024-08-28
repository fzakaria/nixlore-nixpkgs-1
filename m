From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python312Packages.pyopencl: reorder inputs
Date: Wed, 28 Aug 2024 06:57:54 +0000
Message-ID: <337876.patch.20767ff03b98@nixpkgs.nixlore.dev>
In-Reply-To: <337876@nixpkgs.nixlore.dev>
References: <337876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337876/commits/20767ff03b9885153b196a1beb7e412e18bae556
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyopencl/default.nix       | 24 +++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
index 3807b4714c53..85e260a80038 100644
--- a/pkgs/development/python-modules/pyopencl/default.nix
+++ b/pkgs/development/python-modules/pyopencl/default.nix
@@ -1,25 +1,29 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  darwin,
+  ocl-icd,
   buildPythonPackage,
+  fetchFromGitHub,
 
   # build-system
   cmake,
-  scikit-build-core,
-  pathspec,
-  ninja,
   nanobind,
-
-  # dependencies
-  darwin,
+  ninja,
   numpy,
-  ocl-icd,
+  pathspec,
+  scikit-build-core,
+
+  # buildInputs
   opencl-headers,
-  platformdirs,
   pybind11,
-  pytestCheckHook,
+
+  # dependencies
+  platformdirs,
   pytools,
+
+  # checks
+  pytestCheckHook,
 }:
 
 let
