From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python313Packages.moto: 5.0.28 -> 5.1.1
Date: Tue, 04 Mar 2025 01:46:38 +0000
Message-ID: <386892.patch.9f71e38fd6a5@nixpkgs.nixlore.dev>
In-Reply-To: <386892@nixpkgs.nixlore.dev>
References: <386892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386892/commits/9f71e38fd6a5d36ecf3484699493262e63fe295a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/getmoto/moto/blob/5.1.1/CHANGELOG.md
---
 pkgs/development/python-modules/moto/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/moto/default.nix b/pkgs/development/python-modules/moto/default.nix
index d824661a8bcd..366004b12cdb 100644
--- a/pkgs/development/python-modules/moto/default.nix
+++ b/pkgs/development/python-modules/moto/default.nix
@@ -37,7 +37,7 @@
 
 buildPythonPackage rec {
   pname = "moto";
-  version = "5.0.28";
+  version = "5.1.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -46,7 +46,7 @@ buildPythonPackage rec {
     owner = "getmoto";
     repo = "moto";
     tag = version;
-    hash = "sha256-++kkPiI3AOTF+VlvPWhjhuiIjiHQPa3M0Nmh3+1PHSE=";
+    hash = "sha256-KMIOLM7KQqF2JwYWHWAD9GVKRTd2adVBubwWrnlHGoQ=";
   };
 
   build-system = [
@@ -351,6 +351,9 @@ buildPythonPackage rec {
 
     # Parameter validation fails
     "test_conditional_write"
+
+    # Requires newer botocore version
+    "test_dynamodb_with_account_id_routing"
   ];
 
   disabledTestPaths = [
