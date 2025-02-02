From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.langgraph-sdk: 0.1.46 -> 0.1.51
Date: Sun, 02 Feb 2025 23:49:04 +0000
Message-ID: <378968.patch.40b72309ebcb@nixpkgs.nixlore.dev>
In-Reply-To: <378968@nixpkgs.nixlore.dev>
References: <378968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378968/commits/40b72309ebcbaf7116fbd1c1ffd4390645873d03
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langgraph-sdk/default.nix           | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-sdk/default.nix b/pkgs/development/python-modules/langgraph-sdk/default.nix
index beadf9aedf71..71a8e443c88d 100644
--- a/pkgs/development/python-modules/langgraph-sdk/default.nix
+++ b/pkgs/development/python-modules/langgraph-sdk/default.nix
@@ -10,6 +10,7 @@
   httpx,
   httpx-sse,
   orjson,
+  typing-extensions,
 
   # passthru
   writeScript,
@@ -17,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "langgraph-sdk";
-  version = "0.1.43";
+  version = "0.1.51";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = "sdk==${version}";
-    hash = "sha256-mG04V36Aa5Df5pUgr+xWej8i2XYx+O/N61sSzxwN9Go=";
+    hash = "sha256-BkwH9O59gG/OtnFWYEFe2WD0sIidptlkPACX9i7kCb8=";
   };
 
   sourceRoot = "${src.name}/libs/sdk-py";
@@ -35,6 +36,7 @@ buildPythonPackage rec {
     httpx
     httpx-sse
     orjson
+    typing-extensions
   ];
 
   disabledTests = [ "test_aevaluate_results" ]; # Compares execution time to magic number
@@ -54,9 +56,7 @@ buildPythonPackage rec {
       nix-update --commit --version-regex 'checkpointpostgres==(.*)' python3Packages.langgraph-checkpoint-postgres
       nix-update --commit --version-regex 'checkpointsqlite==(.*)' python3Packages.langgraph-checkpoint-sqlite
     '';
-
-    # multiple tags confuse the bulk updater
-    skipBulkUpdate = true;
+    skipBulkUpdate = true; # Broken, see https://github.com/NixOS/nixpkgs/issues/379898
   };
 
   meta = {
