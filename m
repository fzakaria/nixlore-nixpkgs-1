From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.zxing-cpp: refactor
Date: Sun, 05 Nov 2023 05:15:05 +0000
Message-ID: <265575.patch.60404c1edea1@nixpkgs.nixlore.dev>
In-Reply-To: <265575@nixpkgs.nixlore.dev>
References: <265575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265575/commits/60404c1edea1fe50e07ba99088f2211f6b7ac1c9
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- replace checkPhase with pytestCheckHook
- adopt pypa build
---
 .../python-modules/zxing-cpp/default.nix      | 25 ++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/zxing-cpp/default.nix b/pkgs/development/python-modules/zxing-cpp/default.nix
index 02ff95588d70..dbdc4c50effd 100644
--- a/pkgs/development/python-modules/zxing-cpp/default.nix
+++ b/pkgs/development/python-modules/zxing-cpp/default.nix
@@ -1,30 +1,53 @@
 { lib
 , buildPythonPackage
 , cmake
+, setuptools-scm
 , numpy
 , pillow
 , pybind11
 , libzxing-cpp
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "zxing-cpp";
   inherit (libzxing-cpp) src version meta;
+  pyproject = true;
 
   sourceRoot = "${src.name}/wrappers/python";
 
+  # we don't need pybind11 in the root environment
+  # https://pybind11.readthedocs.io/en/stable/installing.html#include-with-pypi
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "pybind11[global]" "pybind11"
+  '';
+
   dontUseCmakeConfigure = true;
 
   propagatedBuildInputs = [
-    pybind11
     numpy
   ];
 
+  buildInputs = [
+    pybind11
+  ];
+
   nativeBuildInputs = [
     cmake
+    setuptools-scm
   ];
 
   nativeCheckInputs = [
     pillow
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [
+    "test.py"
+  ];
+
+  pythonImportsCheck = [
+    "zxingcpp"
   ];
 }
