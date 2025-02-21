From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/25] python313Packages.cftime: migrate to pytest-cov-stub
Date: Fri, 21 Feb 2025 18:22:32 +0000
Message-ID: <384002.patch.24cec2c80958@nixpkgs.nixlore.dev>
In-Reply-To: <384002@nixpkgs.nixlore.dev>
References: <384002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384002/commits/24cec2c80958ba5193d35b152dd6b9731d1ad695
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cftime/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/cftime/default.nix b/pkgs/development/python-modules/cftime/default.nix
index ef33cb69e1ce..06ef5881e993 100644
--- a/pkgs/development/python-modules/cftime/default.nix
+++ b/pkgs/development/python-modules/cftime/default.nix
@@ -4,6 +4,7 @@
   cython,
   fetchPypi,
   numpy,
+  pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
 }:
@@ -20,10 +21,6 @@ buildPythonPackage rec {
     hash = "sha256-UKx2zJ8Qq3vUbkSnHFGmknBRtJm0QH308pqxPXQblC8=";
   };
 
-  postPatch = ''
-    sed -i "/--cov/d" setup.cfg
-  '';
-
   nativeBuildInputs = [
     cython
     numpy
@@ -31,7 +28,10 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ numpy ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "cftime" ];
 
