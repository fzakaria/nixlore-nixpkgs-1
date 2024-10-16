From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-ipware: 2.0.0 -> 3.0.0
Date: Wed, 16 Oct 2024 15:25:20 +0000
Message-ID: <349066.patch.42dee1d3d0b3@nixpkgs.nixlore.dev>
In-Reply-To: <349066@nixpkgs.nixlore.dev>
References: <349066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349066/commits/42dee1d3d0b37efa5db01a653db296a65e47c4f5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/un33k/python-ipware/compare/refs/tags/v2.0.0...v3.0.0

Changelog: https://github.com/un33k/python-ipware/blob/v3.0.0/CHANGELOG.md
---
 .../python-modules/python-ipware/default.nix      | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/python-ipware/default.nix b/pkgs/development/python-modules/python-ipware/default.nix
index 9e63a766bc0f..394f114b095f 100644
--- a/pkgs/development/python-modules/python-ipware/default.nix
+++ b/pkgs/development/python-modules/python-ipware/default.nix
@@ -3,12 +3,13 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
-  unittestCheckHook,
   setuptools,
+  unittestCheckHook,
 }:
+
 buildPythonPackage rec {
   pname = "python-ipware";
-  version = "2.0.0";
+  version = "3.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -16,16 +17,16 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "un33k";
     repo = "python-ipware";
-    rev = "v${version}";
-    hash = "sha256-j43uAcb1dyKe/SHQLLR+QJS6hKGB5qxjb9NiJaUPj8Y=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-S8/HbRztYGzrpLQRTHcvO7Zv3mNn/0+y5PNBYLpd++E=";
   };
 
-  nativeBuildInputs = [ setuptools ];
-
-  pythonImportsCheck = [ "python_ipware" ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [ unittestCheckHook ];
 
+  pythonImportsCheck = [ "python_ipware" ];
+
   meta = with lib; {
     description = "Python package for server applications to retrieve client's IP address";
     homepage = "https://github.com/un33k/python-ipware";
