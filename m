From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] s3ql: format with nixfmt
Date: Wed, 10 Apr 2024 10:10:29 +0000
Message-ID: <303073.patch.1573d996c9fb@nixpkgs.nixlore.dev>
In-Reply-To: <303073@nixpkgs.nixlore.dev>
References: <303073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303073/commits/1573d996c9fb19d2e954c7b41670e7bc9fb7524a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/s3ql/default.nix | 29 ++++++++++-------------------
 1 file changed, 10 insertions(+), 19 deletions(-)

diff --git a/pkgs/tools/backup/s3ql/default.nix b/pkgs/tools/backup/s3ql/default.nix
index 6918528a1fae..4e9fecbbbf1f 100644
--- a/pkgs/tools/backup/s3ql/default.nix
+++ b/pkgs/tools/backup/s3ql/default.nix
@@ -1,8 +1,9 @@
-{ lib
-, fetchFromGitHub
-, python3
-, sqlite
-, which
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  sqlite,
+  which,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -17,15 +18,9 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-7N09b7JwMPliuyv2fEy1gQYaFCMSSvajOBPhNL3DQsg=";
   };
 
-  build-system = with python3.pkgs; [
-    setuptools
-  ];
+  build-system = with python3.pkgs; [ setuptools ];
 
-  nativeBuildInputs = [
-    which
-  ] ++ (with python3.pkgs; [
-    cython
-  ]);
+  nativeBuildInputs = [ which ] ++ (with python3.pkgs; [ cython ]);
 
   propagatedBuildInputs = with python3.pkgs; [
     apsw
@@ -53,13 +48,9 @@ python3.pkgs.buildPythonApplication rec {
     export HOME=$(mktemp -d)
   '';
 
-  pythonImportsCheck = [
-    "s3ql"
-  ];
+  pythonImportsCheck = [ "s3ql" ];
 
-  pytestFlagsArray = [
-    "tests/"
-  ];
+  pytestFlagsArray = [ "tests/" ];
 
   meta = with lib; {
     description = "A full-featured file system for online data storage";
