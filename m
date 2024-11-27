From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312Packages.tinycss2: 1.3.0 -> 1.4.0
Date: Wed, 27 Nov 2024 17:51:57 +0000
Message-ID: <359636.patch.4348c4b5f27e@nixpkgs.nixlore.dev>
In-Reply-To: <359636@nixpkgs.nixlore.dev>
References: <359636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359636/commits/4348c4b5f27e042ef2935edb18007144d26443fd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Kozea/tinycss2/releases/tag/v1.4.0
https://github.com/kozea/tinycss2/compare/v1.3.0...v1.4.0
---
 .../python-modules/tinycss2/default.nix       | 26 ++++++++-----------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/tinycss2/default.nix b/pkgs/development/python-modules/tinycss2/default.nix
index 730bbfc4f4d7..5702722a4c9c 100644
--- a/pkgs/development/python-modules/tinycss2/default.nix
+++ b/pkgs/development/python-modules/tinycss2/default.nix
@@ -3,40 +3,36 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
+  flit-core,
   webencodings,
+  pytest-cov-stub,
   pytestCheckHook,
-  flit-core,
 }:
 
 buildPythonPackage rec {
   pname = "tinycss2";
-  version = "1.3.0";
-  format = "pyproject";
+  version = "1.4.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "kozea";
     repo = "tinycss2";
-
-    # Tag v1.3.0 is missing the actual version number bump.
-    rev = "bda62b101530588718d931d61bcc343a628b9af9";
+    rev = "refs/tags/${version}";
     # for tests
     fetchSubmodules = true;
     hash = "sha256-Exjxdm0VnnjHUKjquXsC/zDmwA7bELHdX1f55IGBjYk=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "'pytest-cov', 'pytest-flake8', 'pytest-isort', 'coverage[toml]'" "" \
-      --replace "--isort --flake8 --cov --no-cov-on-fail" ""
-  '';
-
-  nativeBuildInputs = [ flit-core ];
+  build-system = [ flit-core ];
 
-  propagatedBuildInputs = [ webencodings ];
+  dependencies = [ webencodings ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
 
   meta = with lib; {
     description = "Low-level CSS parser for Python";
