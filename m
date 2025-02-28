From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.hyperscan: 0.7.8 -> 0.7.9
Date: Fri, 28 Feb 2025 16:15:50 +0000
Message-ID: <385831.patch.43779a71ee07@nixpkgs.nixlore.dev>
In-Reply-To: <385831@nixpkgs.nixlore.dev>
References: <385831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385831/commits/43779a71ee07690b0e5683f8268f92e6f3a217ca
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hyperscan/default.nix      | 41 +++++++++++--------
 1 file changed, 25 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/hyperscan/default.nix b/pkgs/development/python-modules/hyperscan/default.nix
index 9b32d7c80813..b2b16464db70 100644
--- a/pkgs/development/python-modules/hyperscan/default.nix
+++ b/pkgs/development/python-modules/hyperscan/default.nix
@@ -3,42 +3,51 @@
   pkgs,
   buildPythonPackage,
   fetchFromGitHub,
-  pdm-backend,
-  setuptools,
-  wheel,
+  symlinkJoin,
+  cmake,
+  ninja,
+  pathspec,
   pcre,
-  pkg-config,
+  scikit-build-core,
   pytestCheckHook,
   pytest-mock,
 }:
-
+let
+  lib-deps = symlinkJoin {
+    name = "hyperscan-static-deps";
+    paths = [
+      (pkgs.hyperscan.override { withStatic = true; })
+      (pcre.overrideAttrs { dontDisableStatic = 0; }).out
+    ];
+  };
+in
 buildPythonPackage rec {
   pname = "hyperscan";
-  version = "0.7.8";
+  version = "0.7.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "darvid";
     repo = "python-hyperscan";
     tag = "v${version}";
-    hash = "sha256-gNXE2VjHRTmIMyoLyTsmC9CuY3YT5ZsKfNZvMRthPn0=";
+    hash = "sha256-tf3dQgY0p+J6GIS8pB3+kvomNVYcbMJ+72T8IVbrnrU=";
   };
 
-  buildInputs = [
-    (pkgs.hyperscan.override { withStatic = true; })
-    # we need static pcre to be built, by default only shared library is built
-    (pcre.overrideAttrs { dontDisableStatic = 0; })
-  ];
+  env.CMAKE_ARGS = "-DHS_SRC_ROOT=${pkgs.hyperscan.src} -DHS_BUILD_LIB_ROOT=${lib-deps}/lib";
+
+  dontUseCmakeConfigure = true;
 
   nativeBuildInputs = [
-    pkg-config
-    pdm-backend
-    setuptools
-    wheel
+    cmake
+    pathspec
+    ninja
+    scikit-build-core
   ];
 
   pythonImportsCheck = [ "hyperscan" ];
 
+  pytestFlagsArray = [ "tests" ];
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-mock
