From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.chex: 0.1.86 -> 0.1.87
Date: Mon, 30 Sep 2024 15:01:10 +0000
Message-ID: <345526.patch.b34ef42813ac@nixpkgs.nixlore.dev>
In-Reply-To: <345526@nixpkgs.nixlore.dev>
References: <345526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345526/commits/b34ef42813acda7f2d3230ada2fe132ba3f43cb4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/deepmind/chex/compare/refs/tags/v0.1.86...v0.1.87

Changelog: https://github.com/google-deepmind/chex/releases/tag/v0.1.87
---
 .../python-modules/chex/default.nix           | 27 ++++++++++---------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/chex/default.nix b/pkgs/development/python-modules/chex/default.nix
index 803c352c7154..3f52a6ac3311 100644
--- a/pkgs/development/python-modules/chex/default.nix
+++ b/pkgs/development/python-modules/chex/default.nix
@@ -1,40 +1,43 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
+
+  # dependencies
   absl-py,
-  cloudpickle,
-  dm-tree,
   jax,
   jaxlib,
   numpy,
-  pytestCheckHook,
   toolz,
   typing-extensions,
+
+  # tests
+  cloudpickle,
+  dm-tree,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "chex";
-  version = "0.1.86";
+  version = "0.1.87";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "deepmind";
     repo = "chex";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Z5Ns4fG5pC99I4xdGjDMKX6YZpTtd1y0TWcIOtr7dug=";
+    hash = "sha256-TPh7XLWHk0y/VLXxHLANUiDmfveHPeMLks9QKf16doo=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     absl-py
-    jaxlib
     jax
+    jaxlib
     numpy
     toolz
     typing-extensions
@@ -48,11 +51,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Chex is a library of utilities for helping to write reliable JAX code";
     homepage = "https://github.com/deepmind/chex";
     changelog = "https://github.com/google-deepmind/chex/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ ndl ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ndl ];
   };
 }
