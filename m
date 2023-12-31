From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.boto3-stubs: refactor
Date: Sun, 31 Dec 2023 13:45:12 +0000
Message-ID: <277922.patch.9f899f7a508c@nixpkgs.nixlore.dev>
In-Reply-To: <277922@nixpkgs.nixlore.dev>
References: <277922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277922/commits/9f899f7a508c3da198b8f6b4eb38bdf5343b44bc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/boto3-stubs/default.nix | 10 +++++++++-
 pkgs/development/python-modules/eiswarnung/default.nix |  4 +---
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 15e2f90eef37..25581a5d7583 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -357,6 +357,8 @@
 , mypy-boto3-workspaces
 , mypy-boto3-workspaces-web
 , mypy-boto3-xray
+, pythonOlder
+, setuptools
 , types-s3transfer
 , typing-extensions
 }:
@@ -364,13 +366,19 @@
 buildPythonPackage rec {
   pname = "boto3-stubs";
   version = "1.34.11";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-GE8NvJAbr/H1slIhjVf7ylt1UhwGQa2aTX+jSqIM+3o=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [
     botocore-stubs
     types-s3transfer
diff --git a/pkgs/development/python-modules/eiswarnung/default.nix b/pkgs/development/python-modules/eiswarnung/default.nix
index c4a3cf9339cb..1a139ef0fa43 100644
--- a/pkgs/development/python-modules/eiswarnung/default.nix
+++ b/pkgs/development/python-modules/eiswarnung/default.nix
@@ -34,9 +34,7 @@ buildPythonPackage rec {
       --replace 'pytz = ">=2022.7.1,<2024.0.0"' 'pytz = "*"'
   '';
 
-  nativeBuildInputs = [
-    poetry-core
-  ];
+
 
   propagatedBuildInputs = [
     aiohttp
