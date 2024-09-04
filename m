From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.google-cloud-logging: 3.10.0 -> 3.11.2
Date: Wed, 04 Sep 2024 08:55:24 +0000
Message-ID: <339491.patch.dbbc22ed8f6b@nixpkgs.nixlore.dev>
In-Reply-To: <339491@nixpkgs.nixlore.dev>
References: <339491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339491/commits/dbbc22ed8f6bb1cfc42bf7c69956dadcf94a8ccb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/googleapis/python-logging/blob/v3.11.2/CHANGELOG.md
---
 .../python-modules/google-cloud-logging/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-logging/default.nix b/pkgs/development/python-modules/google-cloud-logging/default.nix
index 9fbd08a30863..cd8eab718411 100644
--- a/pkgs/development/python-modules/google-cloud-logging/default.nix
+++ b/pkgs/development/python-modules/google-cloud-logging/default.nix
@@ -11,6 +11,7 @@
   google-cloud-testutils,
   grpc-google-iam-v1,
   mock,
+  opentelemetry-api,
   pandas,
   proto-plus,
   protobuf,
@@ -23,24 +24,26 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-logging";
-  version = "3.10.0";
+  version = "3.11.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-2T00c1EkDdsUz+IBmHotMs+df0eLiy+r7TAVtCWzJ08=";
+    pname = "google_cloud_logging";
+    inherit version;
+    hash = "sha256-SJdEHCt09u2pGBwjqIFyI7YUWUMxSoIdZLcp0wdmyys=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     google-api-core
     google-cloud-appengine-logging
     google-cloud-audit-log
     google-cloud-core
     grpc-google-iam-v1
+    opentelemetry-api
     proto-plus
     protobuf
   ] ++ google-api-core.optional-dependencies.grpc;
