From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.m2crypto: fix build, clean up
Date: Sun, 12 May 2024 13:00:49 +0000
Message-ID: <311059.patch.3ad17f6b715f@nixpkgs.nixlore.dev>
In-Reply-To: <311059@nixpkgs.nixlore.dev>
References: <311059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311059/commits/3ad17f6b715fd713e1d591656420eb267cda685c
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/m2crypto/default.nix       | 23 +++++++++----------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/m2crypto/default.nix b/pkgs/development/python-modules/m2crypto/default.nix
index 55de94efe63e..8b87fc606c98 100644
--- a/pkgs/development/python-modules/m2crypto/default.nix
+++ b/pkgs/development/python-modules/m2crypto/default.nix
@@ -4,16 +4,16 @@
   buildPythonPackage,
   fetchPypi,
   openssl,
-  parameterized,
   pytestCheckHook,
   pythonOlder,
-  swig2,
+  setuptools,
+  swig,
 }:
 
 buildPythonPackage rec {
   pname = "m2crypto";
   version = "0.41.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -23,15 +23,11 @@ buildPythonPackage rec {
     hash = "sha256-OhNYx+6EkEbZF4Knd/F4a/AnocHVG1+vjxlDW/w/FJU=";
   };
 
-  nativeBuildInputs = [
-    swig2
-    openssl
-  ];
+  build-system = [ setuptools ];
 
-  buildInputs = [
-    openssl
-    parameterized
-  ];
+  nativeBuildInputs = [ swig ];
+
+  buildInputs = [ openssl ];
 
   env =
     {
@@ -44,7 +40,10 @@ buildPythonPackage rec {
       CPP = "${stdenv.cc.targetPrefix}cpp";
     };
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    openssl
+  ];
 
   pythonImportsCheck = [ "M2Crypto" ];
 
