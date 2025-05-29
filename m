From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.azure-mgmt-databoxedge: 1.0.0 -> 2.0.0
Date: Thu, 29 May 2025 12:29:31 +0000
Message-ID: <412069.patch.5d2496326fbe@nixpkgs.nixlore.dev>
In-Reply-To: <412069@nixpkgs.nixlore.dev>
References: <412069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412069/commits/5d2496326fbe8adcbbf12be5cb58d6afeffe02fc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-databoxedge_2.0.0/sdk/databox/azure-mgmt-databox/CHANGELOG.md
---
 .../azure-mgmt-databoxedge/default.nix             | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-databoxedge/default.nix b/pkgs/development/python-modules/azure-mgmt-databoxedge/default.nix
index 0d3d97aa0b21..18ab824f0e8d 100644
--- a/pkgs/development/python-modules/azure-mgmt-databoxedge/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-databoxedge/default.nix
@@ -4,22 +4,23 @@
   azure-mgmt-core,
   buildPythonPackage,
   fetchPypi,
-  msrest,
+  isodate,
   pythonOlder,
   setuptools,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "azure-mgmt-databoxedge";
-  version = "1.0.0";
+  version = "2.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
 
   src = fetchPypi {
-    inherit pname version;
-    extension = "zip";
-    hash = "sha256-BAkAYrwejwDC9FMVo7zrD7OzR57BR01xuINC4TSZsIc=";
+    pname = "azure_mgmt_databoxedge";
+    inherit version;
+    hash = "sha256-8Y8GbQJ8maIkmY08R0CBJoIVmr44z1joewl3DKssrMA=";
   };
 
   build-system = [ setuptools ];
@@ -27,7 +28,8 @@ buildPythonPackage rec {
   dependencies = [
     azure-common
     azure-mgmt-core
-    msrest
+    isodate
+    typing-extensions
   ];
 
   # no tests in pypi tarball
