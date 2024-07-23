From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.cloudsplaining: refactor
Date: Tue, 23 Jul 2024 19:45:41 +0000
Message-ID: <329487.patch.b104b418767e@nixpkgs.nixlore.dev>
In-Reply-To: <329487@nixpkgs.nixlore.dev>
References: <329487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329487/commits/b104b418767e64291d365cbe26092163748ccc82
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
---
 .../python-modules/cloudsplaining/default.nix | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/cloudsplaining/default.nix b/pkgs/development/python-modules/cloudsplaining/default.nix
index 9f5ec4ce119d..fa8b93558fb4 100644
--- a/pkgs/development/python-modules/cloudsplaining/default.nix
+++ b/pkgs/development/python-modules/cloudsplaining/default.nix
@@ -14,23 +14,31 @@
   pythonOlder,
   pyyaml,
   schema,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "cloudsplaining";
   version = "0.6.3";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "salesforce";
-    repo = pname;
+    repo = "cloudsplaining";
     rev = "refs/tags/${version}";
     hash = "sha256-mRWfb14zKS141cYzShXY+OoHWfs9PB1oJu3spsvv6mI=";
   };
 
-  propagatedBuildInputs = [
+  postPatch = ''
+    # Ignore pinned versions
+    sed -i "s/'\(.*\)\(==\|>=\).*'/'\1'/g" requirements.txt
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
     boto3
     botocore
     cached-property
@@ -45,11 +53,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  postPatch = ''
-    # Ignore pinned versions
-    sed -i "s/'\(.*\)\(==\|>=\).*'/'\1'/g" requirements.txt
-  '';
-
   disabledTests = [
     "test_policy_expansion"
     "test_statement_details_for_allow_not_action"
@@ -59,9 +62,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Python module for AWS IAM security assessment";
-    mainProgram = "cloudsplaining";
     homepage = "https://github.com/salesforce/cloudsplaining";
+    changelog = "https://github.com/salesforce/cloudsplaining/releases/tag/${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "cloudsplaining";
   };
 }
