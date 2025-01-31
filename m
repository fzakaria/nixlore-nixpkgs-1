From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dm-tree: 0.1.8 -> 0.1.9
Date: Fri, 31 Jan 2025 11:06:01 +0000
Message-ID: <378247.patch.54c1c0c2e3e5@nixpkgs.nixlore.dev>
In-Reply-To: <378247@nixpkgs.nixlore.dev>
References: <378247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378247/commits/54c1c0c2e3e5d8a8aa89f9f178d0d7df08c59c3a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/deepmind/tree/compare/refs/tags/0.1.8...0.1.9

Changelog: https://github.com/google-deepmind/tree/releases/tag/0.1.9
---
 .../python-modules/dm-tree/default.nix        | 40 ++++++++-----------
 1 file changed, 17 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/dm-tree/default.nix b/pkgs/development/python-modules/dm-tree/default.nix
index 0989d978445b..8192377125f5 100644
--- a/pkgs/development/python-modules/dm-tree/default.nix
+++ b/pkgs/development/python-modules/dm-tree/default.nix
@@ -1,9 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchpatch,
   fetchFromGitHub,
-  stdenv,
 
   # nativeBuildInputs
   cmake,
@@ -15,41 +13,35 @@
   # build-system
   setuptools,
 
-  # checks
+  # dependencies
   absl-py,
   attrs,
   numpy,
   wrapt,
 }:
-let
-  patchCMakeAbseil = fetchpatch {
-    name = "0001-don-t-rebuild-abseil.patch";
-    url = "https://raw.githubusercontent.com/conda-forge/dm-tree-feedstock/93a91aa2c13240cecf88133e2885ade9121b464a/recipe/patches/0001-don-t-rebuild-abseil.patch";
-    hash = "sha256-bho7lXAV5xHkPmWy94THJtx+6i+px5w6xKKfThvBO/M=";
-  };
-  patchCMakePybind = fetchpatch {
-    name = "0002-don-t-fetch-pybind11.patch";
-    url = "https://raw.githubusercontent.com/conda-forge/dm-tree-feedstock/93a91aa2c13240cecf88133e2885ade9121b464a/recipe/patches/0002-don-t-fetch-pybind11.patch";
-    hash = "sha256-41XIouQ4Fm1yewaxK9erfcnkGBS6vgdvMm/DyF0rsKg=";
-  };
-in
 buildPythonPackage rec {
   pname = "dm-tree";
-  version = "0.1.8";
+  version = "0.1.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "deepmind";
     repo = "tree";
     tag = version;
-    hash = "sha256-VvSJTuEYjIz/4TTibSLkbg65YmcYqHImTHOomeorMJc=";
+    hash = "sha256-cHuaqA89r90TCPVHNP7B1cfK+WxqmfTXndJ/dRdmM24=";
   };
 
-  patches = [
-    patchCMakeAbseil
-    patchCMakePybind
-  ] ++ (lib.optional stdenv.hostPlatform.isDarwin ./0003-don-t-configure-apple.patch);
-
+  # Allows to forward cmake args through the conventional `cmakeFlags`
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail \
+        "cmake_args = [" \
+        'cmake_args = [ *os.environ.get("cmakeFlags", "").split(),'
+  '';
+  cmakeFlags = [
+    (lib.cmakeBool "USE_SYSTEM_ABSEIL" true)
+    (lib.cmakeBool "USE_SYSTEM_PYBIND11" true)
+  ];
   dontUseCmakeConfigure = true;
 
   nativeBuildInputs = [
@@ -64,7 +56,9 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  nativeCheckInputs = [
+  # It is unclear whether those are runtime dependencies or simply test dependencies
+  # https://github.com/google-deepmind/tree/issues/127
+  dependencies = [
     absl-py
     attrs
     numpy
