From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python312Packages.grpcio: 1.64.1 -> 1.67.0
Date: Tue, 22 Oct 2024 08:59:11 +0000
Message-ID: <350432.patch.da16a24f0aff@nixpkgs.nixlore.dev>
In-Reply-To: <350432@nixpkgs.nixlore.dev>
References: <350432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350432/commits/da16a24f0aff890f114d545b7d5fee89f458dc8b
X-GitHub-Login: scraptux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/grpc/grpc/releases/tag/v1.67.0
---
 .../python-modules/grpcio/default.nix         | 36 +++++++++----------
 1 file changed, 16 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio/default.nix b/pkgs/development/python-modules/grpcio/default.nix
index 8cff17c81eb4..976b3e9c2736 100644
--- a/pkgs/development/python-modules/grpcio/default.nix
+++ b/pkgs/development/python-modules/grpcio/default.nix
@@ -2,24 +2,24 @@
   lib,
   stdenv,
   buildPythonPackage,
+  c-ares,
+  cython,
   fetchPypi,
   grpc,
-  six,
-  protobuf,
-  enum34 ? null,
-  futures ? null,
-  isPy27,
-  pkg-config,
-  cython,
-  c-ares,
   openssl,
+  pkg-config,
+  protobuf,
+  pythonOlder,
+  setuptools,
   zlib,
 }:
 
 buildPythonPackage rec {
   pname = "grpcio";
-  format = "setuptools";
-  version = "1.66.2";
+  version = "1.67.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
@@ -31,6 +31,8 @@ buildPythonPackage rec {
     "dev"
   ];
 
+  build-system = [ setuptools ];
+
   nativeBuildInputs = [
     cython
     pkg-config
@@ -41,15 +43,8 @@ buildPythonPackage rec {
     openssl
     zlib
   ];
-  propagatedBuildInputs =
-    [
-      six
-      protobuf
-    ]
-    ++ lib.optionals (isPy27) [
-      enum34
-      futures
-    ];
+
+  dependencies = [ protobuf ];
 
   preBuild =
     ''
@@ -76,8 +71,9 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "HTTP/2-based RPC framework";
-    license = licenses.asl20;
     homepage = "https://grpc.io/grpc/python/";
+    changelog = "https://github.com/grpc/grpc/releases/tag/v${version}";
+    license = licenses.asl20;
     maintainers = [ ];
   };
 }
