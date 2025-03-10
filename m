From: "Bryan Bennett" <Bryan.Bennett@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python313Packages.simplekv: Add dependency groups for backends
Date: Mon, 10 Mar 2025 19:59:22 +0000
Message-ID: <388796.patch.613cca163818@nixpkgs.nixlore.dev>
In-Reply-To: <388796@nixpkgs.nixlore.dev>
References: <388796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388796/commits/613cca1638182c1d4ca3edc3264c323b9e61c3b9
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/simplekv/default.nix       | 32 ++++++++++++++++---
 1 file changed, 27 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/simplekv/default.nix b/pkgs/development/python-modules/simplekv/default.nix
index 42d0ffa39a54..85828fdb1ead 100644
--- a/pkgs/development/python-modules/simplekv/default.nix
+++ b/pkgs/development/python-modules/simplekv/default.nix
@@ -1,12 +1,21 @@
 {
   lib,
   buildPythonPackage,
-  dulwich,
   fetchFromGitHub,
-  mock,
-  pytestCheckHook,
   pythonOlder,
   setuptools,
+
+  # optional dependencies
+  azure-storage-blob,
+  boto3,
+  dulwich,
+  google-cloud-storage,
+  pymongo,
+  redis,
+
+  # testing
+  mock,
+  pytestCheckHook,
   six,
 }:
 
@@ -27,11 +36,10 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   nativeCheckInputs = [
-    dulwich
     mock
     pytestCheckHook
     six
-  ];
+  ] ++ optional-dependencies.git;
 
   pythonImportsCheck = [ "simplekv" ];
 
@@ -40,6 +48,20 @@ buildPythonPackage rec {
     "test_concurrent_mkdir"
   ];
 
+  optional-dependencies = {
+    amazon = [ boto3 ];
+    azure = [ azure-storage-blob ];
+    google = [ google-cloud-storage ];
+    redis = [ redis ];
+    mongodb = [ pymongo ];
+    git = [ dulwich ];
+    /*
+      Additional potential dependencies not exposed here:
+        sqlalchemy: Our version is too new for simplekv
+        appengine-python-standard: Not packaged in nixpkgs
+    */
+  };
+
   meta = with lib; {
     description = "Simple key-value store for binary data";
     homepage = "https://github.com/mbr/simplekv";
