From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.google-cloud-audit-log: 0.2.5 -> 0.3.0
Date: Wed, 04 Sep 2024 08:19:21 +0000
Message-ID: <339473.patch.a007e5a39870@nixpkgs.nixlore.dev>
In-Reply-To: <339473@nixpkgs.nixlore.dev>
References: <339473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339473/commits/a007e5a398708703a36fce195c2f98a77891a532
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/googleapis/python-audit-log/blob/v0.3.0/CHANGELOG.md
---
 .../google-cloud-audit-log/default.nix           | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-audit-log/default.nix b/pkgs/development/python-modules/google-cloud-audit-log/default.nix
index 113e8a0c3dda..aa05e225fd9b 100644
--- a/pkgs/development/python-modules/google-cloud-audit-log/default.nix
+++ b/pkgs/development/python-modules/google-cloud-audit-log/default.nix
@@ -5,26 +5,30 @@
   googleapis-common-protos,
   protobuf,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "google-cloud-audit-log";
-  version = "0.2.5";
-  format = "setuptools";
+  version = "0.3.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-huL6ujODrcj9BKW9f9T5YLPkrtqn7ZUPL4kc4WkC62s=";
+    pname = "google_cloud_audit_log";
+    inherit version;
+    hash = "sha256-kBQoslcCDYwdETPg+gBBZKVV5aOVx8o827hIZRPfOmU=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     googleapis-common-protos
     protobuf
   ];
 
-  # tests are a bit wonky to setup and are not very deep either
+  # Tests are a bit wonky to setup and are not very deep either
   doCheck = false;
 
   pythonImportsCheck = [ "google.cloud.audit" ];
