From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.mung: refactor
Date: Tue, 17 Oct 2023 06:10:11 +0000
Message-ID: <261574.patch.6e8a0ca7ab6d@nixpkgs.nixlore.dev>
In-Reply-To: <261574@nixpkgs.nixlore.dev>
References: <261574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261574/commits/6e8a0ca7ab6d0e89705311d6251e6d8f88ac4875
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add pythonImportsCheck
- introduce a new parameter for pyproject
---
 pkgs/development/python-modules/mung/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mung/default.nix b/pkgs/development/python-modules/mung/default.nix
index 5001a59e60d2..03fcd29dba75 100644
--- a/pkgs/development/python-modules/mung/default.nix
+++ b/pkgs/development/python-modules/mung/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, setuptools
 , lxml
 , numpy
 , pytestCheckHook
@@ -12,6 +13,7 @@ in
 buildPythonPackage {
   pname = "mung";
   inherit version;
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OMR-Research";
@@ -20,7 +22,9 @@ buildPythonPackage {
     hash = "sha256-NSKaJkJRevTy5gh6/ik8Qe46bOPdznsmXPgh7Xz7vXQ=";
   };
 
-  format = "setuptools";
+  nativeBuildInputs = [
+    setuptools
+  ];
 
   propagatedBuildInputs = [
     lxml
@@ -32,6 +36,10 @@ buildPythonPackage {
     pytestCheckHook
   ];
 
+  pythonImportsCheck = [
+    "mung"
+  ];
+
   meta = with lib; {
     description = "Music Notation Graph: a data model for optical music recognition";
     homepage = "https://github.com/OMR-Research/mung";
