From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.gplaycli: refactor
Date: Sun, 26 May 2024 06:36:03 +0000
Message-ID: <314771.patch.3b45590566f0@nixpkgs.nixlore.dev>
In-Reply-To: <314771@nixpkgs.nixlore.dev>
References: <314771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314771/commits/3b45590566f0f5c30c58a3e1207c479a1454e088
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gplaycli/default.nix       | 28 ++++---------------
 1 file changed, 6 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/gplaycli/default.nix b/pkgs/development/python-modules/gplaycli/default.nix
index cf427d0560c2..323e3701f4ae 100644
--- a/pkgs/development/python-modules/gplaycli/default.nix
+++ b/pkgs/development/python-modules/gplaycli/default.nix
@@ -1,25 +1,18 @@
 {
   lib,
-  args,
   buildPythonPackage,
-  clint,
   fetchFromGitHub,
-  libffi,
   matlink-gpapi,
-  ndg-httpsclient,
-  protobuf,
-  pyasn1,
   pyaxmlparser,
   pytestCheckHook,
   pythonOlder,
-  requests,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "gplaycli";
   version = "3.29";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
@@ -30,17 +23,12 @@ buildPythonPackage rec {
     hash = "sha256-uZBrIxnDSaJDOPcD7J4SCPr9nvecDDR9h+WnIjIP7IE=";
   };
 
-  propagatedBuildInputs = [
-    libffi
-    pyasn1
-    clint
-    ndg-httpsclient
-    protobuf
-    requests
-    args
+  build-system = [ setuptools ];
+
+  dependencies = [
     matlink-gpapi
     pyaxmlparser
-    setuptools
+    setuptools # require pkg_resources
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -54,11 +42,7 @@ buildPythonPackage rec {
   disabledTests = [
     "test_alter_token"
     "test_another_device"
-    "test_connection_credentials"
-    "test_connection_token"
-    "test_download_additional_files"
-    "test_download_focus"
-    "test_download_version"
+    "test_connection"
     "test_download"
     "test_search"
     "test_update"
