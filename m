From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python311Packages.msgraph-sdk: use nixfmt
Date: Fri, 16 Feb 2024 09:59:11 +0000
Message-ID: <289246.patch.57442397aab8@nixpkgs.nixlore.dev>
In-Reply-To: <289246@nixpkgs.nixlore.dev>
References: <289246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289246/commits/57442397aab8adf03d8e6ffd4e13d39bb3c8dff3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/msgraph-sdk/default.nix    | 33 +++++++++----------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/msgraph-sdk/default.nix b/pkgs/development/python-modules/msgraph-sdk/default.nix
index a3ad7b98b356..90ec95814a0e 100644
--- a/pkgs/development/python-modules/msgraph-sdk/default.nix
+++ b/pkgs/development/python-modules/msgraph-sdk/default.nix
@@ -1,15 +1,16 @@
-{ lib
-, azure-identity
-, buildPythonPackage
-, fetchFromGitHub
-, microsoft-kiota-abstractions
-, microsoft-kiota-authentication-azure
-, microsoft-kiota-http
-, microsoft-kiota-serialization-json
-, microsoft-kiota-serialization-text
-, msgraph-core
-, pythonOlder
-, setuptools
+{
+  lib,
+  azure-identity,
+  buildPythonPackage,
+  fetchFromGitHub,
+  microsoft-kiota-abstractions,
+  microsoft-kiota-authentication-azure,
+  microsoft-kiota-http,
+  microsoft-kiota-serialization-json,
+  microsoft-kiota-serialization-text,
+  msgraph-core,
+  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -26,9 +27,7 @@ buildPythonPackage rec {
     hash = "sha256-fAchReqVhkVhT48UrTnBUQerHmgB7qxpey0xrgxIVDs=";
   };
 
-  nativeBuildInputs = [
-    setuptools
-  ];
+  nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [
     azure-identity
@@ -43,9 +42,7 @@ buildPythonPackage rec {
   # Module doesn't have tests
   doCheck = false;
 
-  pythonImportsCheck = [
-    "msgraph"
-  ];
+  pythonImportsCheck = [ "msgraph" ];
 
   meta = with lib; {
     description = "Microsoft Graph SDK for Python";
