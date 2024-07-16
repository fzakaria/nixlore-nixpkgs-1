From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.prometrix: 0.1.18-unstable-2024-04-30 -> 0.1.18
Date: Tue, 16 Jul 2024 13:42:35 +0000
Message-ID: <327659.patch.29edb28c9703@nixpkgs.nixlore.dev>
In-Reply-To: <327659@nixpkgs.nixlore.dev>
References: <327659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327659/commits/29edb28c9703a64e8d744f5e4bc01ee4d4495f5a
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/prometrix/default.nix      | 31 ++++++-------------
 1 file changed, 10 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/prometrix/default.nix b/pkgs/development/python-modules/prometrix/default.nix
index 52e0621136c7..b6874d4c3794 100644
--- a/pkgs/development/python-modules/prometrix/default.nix
+++ b/pkgs/development/python-modules/prometrix/default.nix
@@ -1,40 +1,36 @@
 {
-  lib,
   boto3,
   botocore,
   buildPythonPackage,
   dateparser,
-  fetchFromGitHub,
+  fetchPypi,
+  lib,
   matplotlib,
   numpy,
   pandas,
   poetry-core,
   prometheus-api-client,
-  pydantic,
+  pydantic_1,
   requests,
 }:
 
 buildPythonPackage rec {
   pname = "prometrix";
-  version = "0.1.18-unstable-2024-04-30";
+  version = "0.1.18";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "robusta-dev";
-    repo = "prometrix";
-    # https://github.com/robusta-dev/prometrix/issues/19
-    rev = "35128847d46016b88455e0a98f0eeec08d042107";
-    hash = "sha256-g8ZqgL9ETVwpKLMQS7s7A4GpSGfaFEDLOr8JBvFl2C4=";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-PqV0zMFmBPcLPn2YexIJZ7f2IDPJBumu843rLnTBXpI=";
   };
 
+  build-system = [ poetry-core ];
+
   pythonRelaxDeps = [
     "pydantic"
     "urllib3"
   ];
 
-  build-system = [ poetry-core ];
-
-
   dependencies = [
     boto3
     botocore
@@ -43,14 +39,10 @@ buildPythonPackage rec {
     numpy
     pandas
     prometheus-api-client
-    pydantic
+    pydantic_1
     requests
   ];
 
-  # Fixture is missing
-  # https://github.com/robusta-dev/prometrix/issues/9
-  doCheck = false;
-
   pythonImportsCheck = [ "prometrix" ];
 
   meta = with lib; {
@@ -62,8 +54,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/robusta-dev/prometrix";
     license = licenses.mit;
     maintainers = with maintainers; [ azahi ];
-    # prometheus-api-client 0.5.5 is not working
-    # https://github.com/robusta-dev/prometrix/issues/14
-    broken = versionAtLeast prometheus-api-client.version "0.5.3";
   };
 }
