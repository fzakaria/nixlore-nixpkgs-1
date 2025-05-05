From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python313Packages.pynamodb: 6.0.1 -> 6.0.2
Date: Mon, 05 May 2025 23:39:57 +0000
Message-ID: <404517.patch.8bef281794cd@nixpkgs.nixlore.dev>
In-Reply-To: <404517@nixpkgs.nixlore.dev>
References: <404517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404517/commits/8bef281794cdd31d42051e4974ce43a5a882d1ba
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pynamodb/PynamoDB/compare/refs/tags/6.0.1...refs/tags/6.0.2

Changelog: https://github.com/pynamodb/PynamoDB/releases/tag/6.0.2
---
 pkgs/development/python-modules/pynamodb/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynamodb/default.nix b/pkgs/development/python-modules/pynamodb/default.nix
index dfccf2bad32e..aeabc70b8688 100644
--- a/pkgs/development/python-modules/pynamodb/default.nix
+++ b/pkgs/development/python-modules/pynamodb/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "pynamodb";
-  version = "6.0.1";
+  version = "6.0.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "pynamodb";
     repo = "PynamoDB";
     tag = version;
-    hash = "sha256-OcrES+1F95KjhRXpEukzbuDfTXU4hyJqxGjD1xMcdKE=";
+    hash = "sha256-i4cO1fzERKHJW2Ym0ogc2YID3IXVpBVDE33UumxvvHE=";
   };
 
   build-system = [ setuptools ];
@@ -57,6 +57,8 @@ buildPythonPackage rec {
     # require a local dynamodb instance
     "test_create_table"
     "test_create_table__incompatible_indexes"
+    # https://github.com/pynamodb/PynamoDB/issues/1265
+    "test_connection_make_api_call__binary_attributes"
   ];
 
   meta = with lib; {
