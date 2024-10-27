From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.grpcio: 1.64.1 -> 1.66.1
Date: Sun, 27 Oct 2024 16:57:15 +0000
Message-ID: <351705.patch.241c75ed1c4d@nixpkgs.nixlore.dev>
In-Reply-To: <351705@nixpkgs.nixlore.dev>
References: <351705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351705/commits/241c75ed1c4d5ca867656299fee8824c97671931
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/grpcio/default.nix         | 40 +++++++++++++------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio/default.nix b/pkgs/development/python-modules/grpcio/default.nix
index 5dc26d50be2b..6316b9604f3b 100644
--- a/pkgs/development/python-modules/grpcio/default.nix
+++ b/pkgs/development/python-modules/grpcio/default.nix
@@ -1,29 +1,38 @@
 {
   lib,
   stdenv,
+  grpc,
   buildPythonPackage,
   fetchPypi,
-  grpc,
-  six,
-  protobuf,
-  enum34 ? null,
-  futures ? null,
-  isPy27,
-  pkg-config,
+
+  # build-system
+  setuptools,
+
+  # nativeBuildInputs
   cython,
+  pkg-config,
+
+  # buildInputs
   c-ares,
   openssl,
   zlib,
+
+  # dependencies
+  six,
+  protobuf,
+  isPy27,
+  enum34 ? null,
+  futures ? null,
 }:
 
 buildPythonPackage rec {
   pname = "grpcio";
-  format = "setuptools";
-  version = "1.64.1";
+  version = "1.66.1";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-jVHdHFnV+g80JmuAo4BewpofJkJcKlRzYTP22H/Eloo=";
+    hash = "sha256-NTNPnJdFrdPjV+M3J1b9MtklvVLEHal/Tf2vveC/DuI=";
   };
 
   outputs = [
@@ -31,6 +40,10 @@ buildPythonPackage rec {
     "dev"
   ];
 
+  build-system = [
+    setuptools
+  ];
+
   nativeBuildInputs = [
     cython
     pkg-config
@@ -41,7 +54,7 @@ buildPythonPackage rec {
     openssl
     zlib
   ];
-  propagatedBuildInputs =
+  dependencies =
     [
       six
       protobuf
@@ -74,10 +87,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "grpc" ];
 
-  meta = with lib; {
+  meta = {
     description = "HTTP/2-based RPC framework";
-    license = licenses.asl20;
+    license = lib.licenses.asl20;
     homepage = "https://grpc.io/grpc/python/";
+    changelog = "https://github.com/grpc/grpc/releases/tag/v${version}";
     maintainers = [ ];
   };
 }
