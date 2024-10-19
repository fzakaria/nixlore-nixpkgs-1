From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.grpcio: 1.64.1 -> 1.67.0
Date: Sat, 19 Oct 2024 08:57:25 +0000
Message-ID: <349727.patch.098494354d43@nixpkgs.nixlore.dev>
In-Reply-To: <349727@nixpkgs.nixlore.dev>
References: <349727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349727/commits/098494354d43dc4ba00374df0e31649e685f287d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/grpc/grpc/releases/tag/v1.67.0
---
 .../python-modules/grpcio/default.nix         | 38 +++++++++----------
 1 file changed, 17 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio/default.nix b/pkgs/development/python-modules/grpcio/default.nix
index 5dc26d50be2b..f73509fe7bce 100644
--- a/pkgs/development/python-modules/grpcio/default.nix
+++ b/pkgs/development/python-modules/grpcio/default.nix
@@ -2,28 +2,28 @@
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
-  version = "1.64.1";
+  version = "1.67.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-jVHdHFnV+g80JmuAo4BewpofJkJcKlRzYTP22H/Eloo=";
+    hash = "sha256-4JCyVT4Noch1RJyOdQc91EFd1xyb3mpAYkD99MDuRnw=";
   };
 
   outputs = [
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
