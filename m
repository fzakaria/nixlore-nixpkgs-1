From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python311Packages.swift: 2.33.0 -> 2.34.0
Date: Thu, 12 Sep 2024 18:32:27 +0000
Message-ID: <341431.patch.68bf1f1208b0@nixpkgs.nixlore.dev>
In-Reply-To: <341431@nixpkgs.nixlore.dev>
References: <341431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341431/commits/68bf1f1208b0e793f1770111a48dad35b7735634
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openstack/swift/compare/2.33.0...2.34.0
---
 .../python-modules/swift/default.nix          | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/swift/default.nix b/pkgs/development/python-modules/swift/default.nix
index ddcecdb3e6b3..26806dea71a8 100644
--- a/pkgs/development/python-modules/swift/default.nix
+++ b/pkgs/development/python-modules/swift/default.nix
@@ -25,12 +25,12 @@
 
 buildPythonPackage rec {
   pname = "swift";
-  version = "2.33.0";
-  format = "setuptools";
+  version = "2.34.0";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-4TlJcquK8MC9zQfLKmb88B5xHje1kbPD2jSLiR+N8hs=";
+    hash = "sha256-ZvdWWvPUdZIEadxV0nhqgTXhgJJu+hD1LnYCAP+9gpM=";
   };
 
   postPatch = ''
@@ -38,9 +38,11 @@ buildPythonPackage rec {
     rm test/functional/s3api/{__init__.py,s3_test_client.py}
   '';
 
-  nativeBuildInputs = [
-    installShellFiles
+  nativeBuildInputs = [ installShellFiles ];
+
+  build-system = [
     pbr
+    setuptools
   ];
 
   propagatedBuildInputs = [
@@ -57,17 +59,17 @@ buildPythonPackage rec {
     xattr
   ];
 
-  postInstall = ''
-    installManPage doc/manpages/*
-  '';
-
-  nativeCheckInputs = [
+  dependencies = [
     boto3
     mock
     stestr
     swiftclient
   ];
 
+  postInstall = ''
+    installManPage doc/manpages/*
+  '';
+
   # a lot of tests currently fail while establishing a connection
   doCheck = false;
 
