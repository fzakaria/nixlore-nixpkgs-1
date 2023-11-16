From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python311Packages.construct: refactor
Date: Thu, 16 Nov 2023 08:24:10 +0000
Message-ID: <267848.patch.130a0460c126@nixpkgs.nixlore.dev>
In-Reply-To: <267848@nixpkgs.nixlore.dev>
References: <267848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267848/commits/130a0460c126029b7ea51f6509b3be38895c379c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update ordering
- run nixpkgs-fmt
---
 .../python-modules/construct/default.nix      | 46 ++++++++++++++-----
 1 file changed, 35 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/construct/default.nix b/pkgs/development/python-modules/construct/default.nix
index c2ebfa45abb4..c5d3ff901af5 100644
--- a/pkgs/development/python-modules/construct/default.nix
+++ b/pkgs/development/python-modules/construct/default.nix
@@ -1,34 +1,58 @@
-{ lib, stdenv, buildPythonPackage, fetchFromGitHub, pythonOlder
-, pytestCheckHook, pytest-benchmark, numpy, arrow, ruamel-yaml
-, lz4, cloudpickle
+{ lib
+, stdenv
+, arrow
+, buildPythonPackage
+, cloudpickle
+, fetchFromGitHub
+, lz4
+, numpy
+, pytest-benchmark
+, pytestCheckHook
+, pythonOlder
+, ruamel-yaml
+, setuptools
 }:
 
 buildPythonPackage rec {
-  pname   = "construct";
+  pname = "construct";
   version = "2.10.68";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
-  # no tests in PyPI tarball
   src = fetchFromGitHub {
-    owner  = pname;
-    repo   = pname;
-    rev    = "v${version}";
+    owner = "construct";
+    repo = "construct";
+    rev = "refs/tags/v${version}";
     hash = "sha256-bp/YyRFP0rrBHPyhiqnn6o1iC5l61oedShZ2phGeqaw=";
   };
 
-  # not an explicit dependency, but it's imported by an entrypoint
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [
+    # Not an explicit dependency, but it's imported by an entrypoint
     lz4
   ];
 
-  nativeCheckInputs = [ pytestCheckHook numpy arrow ruamel-yaml cloudpickle ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    numpy
+    arrow
+    ruamel-yaml
+    cloudpickle
+  ];
 
   pythonImportsCheck = [
     "construct"
   ];
 
-  disabledTests = [ "test_benchmarks" ] ++ lib.optionals stdenv.isDarwin [ "test_multiprocessing" ];
+  disabledTests = [
+    "test_benchmarks"
+  ] ++ lib.optionals stdenv.isDarwin [
+    "test_multiprocessing"
+  ];
 
   meta = with lib; {
     description = "Powerful declarative parser (and builder) for binary data";
