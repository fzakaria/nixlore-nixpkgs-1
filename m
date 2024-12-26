From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python313Packages.swift: fix dependencies, remove python 3.9 workarounds
Date: Thu, 26 Dec 2024 21:06:22 +0000
Message-ID: <368412.patch.a2b2e9642f64@nixpkgs.nixlore.dev>
In-Reply-To: <368412@nixpkgs.nixlore.dev>
References: <368412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368412/commits/a2b2e9642f6441fcd5b1221126a87d980f80fab8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swift/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/swift/default.nix b/pkgs/development/python-modules/swift/default.nix
index 26806dea71a8..483958aedc61 100644
--- a/pkgs/development/python-modules/swift/default.nix
+++ b/pkgs/development/python-modules/swift/default.nix
@@ -11,7 +11,6 @@
   libredirect,
   lxml,
   mock,
-  netifaces,
   pastedeploy,
   pbr,
   pyeclib,
@@ -33,11 +32,6 @@ buildPythonPackage rec {
     hash = "sha256-ZvdWWvPUdZIEadxV0nhqgTXhgJJu+hD1LnYCAP+9gpM=";
   };
 
-  postPatch = ''
-    # files requires boto which is incompatible with python 3.9
-    rm test/functional/s3api/{__init__.py,s3_test_client.py}
-  '';
-
   nativeBuildInputs = [ installShellFiles ];
 
   build-system = [
@@ -45,21 +39,19 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     cryptography
     eventlet
     greenlet
     lxml
-    netifaces
     pastedeploy
     pyeclib
     requests
-    setuptools
     six
     xattr
   ];
 
-  dependencies = [
+  nativeCheckInputs = [
     boto3
     mock
     stestr
