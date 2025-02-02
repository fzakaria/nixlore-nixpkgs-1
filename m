From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.langgraph: 0.2.56 -> 0.2.70
Date: Sun, 02 Feb 2025 23:49:03 +0000
Message-ID: <378968.patch.417aac8ea5d4@nixpkgs.nixlore.dev>
In-Reply-To: <378968@nixpkgs.nixlore.dev>
References: <378968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378968/commits/417aac8ea5d4dd4c7a6590c67b39362d4f749812
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/langchain-ai/langgraph/releases/tag/0.2.70
---
 .../python-modules/langgraph/default.nix         | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph/default.nix b/pkgs/development/python-modules/langgraph/default.nix
index 251da435a1ee..c2a4326df3d2 100644
--- a/pkgs/development/python-modules/langgraph/default.nix
+++ b/pkgs/development/python-modules/langgraph/default.nix
@@ -35,14 +35,14 @@
 
 buildPythonPackage rec {
   pname = "langgraph";
-  version = "0.2.56";
+  version = "0.2.70";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
-    tag = version;
-    hash = "sha256-X/IMNEmggu9bSJFUaTohbFYxGZBguf+eFb3ObmQGplk=";
+    tag = "${version}";
+    hash = "sha256-Vz2ZoikEZuMvt3j9tvBIcXCwWSrCV8MI7x9PIHodl8Y=";
   };
 
   postgresqlTestSetupPost = ''
@@ -112,12 +112,14 @@ buildPythonPackage rec {
     # psycopg.errors.InsufficientPrivilege: permission denied to create database
     "tests/test_pregel_async.py"
     "tests/test_pregel.py"
+    "tests/test_large_cases.py"
+    "tests/test_large_cases_async.py"
   ];
 
-  passthru.updateScript = langgraph-sdk.updateScript;
-
-  # multiple tags confuse the bulk updater
-  passthru.skipBulkUpdate = true;
+  passthru = {
+    inherit (langgraph-sdk) updateScript;
+    skipBulkUpdate = true; # Broken, see https://github.com/NixOS/nixpkgs/issues/379898
+  };
 
   meta = {
     description = "Build resilient language agents as graphs";
