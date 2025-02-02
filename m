From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.langgraph-checkpoint-duckdb: 2.0.1 -> 2.0.2
Date: Sun, 02 Feb 2025 23:49:06 +0000
Message-ID: <378968.patch.8a1334a62beb@nixpkgs.nixlore.dev>
In-Reply-To: <378968@nixpkgs.nixlore.dev>
References: <378968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378968/commits/8a1334a62beb3c84eec0c75d5329303840722a19
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../langgraph-checkpoint-duckdb/default.nix          | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-checkpoint-duckdb/default.nix b/pkgs/development/python-modules/langgraph-checkpoint-duckdb/default.nix
index a140a10b74ab..a0ca4c328599 100644
--- a/pkgs/development/python-modules/langgraph-checkpoint-duckdb/default.nix
+++ b/pkgs/development/python-modules/langgraph-checkpoint-duckdb/default.nix
@@ -9,21 +9,18 @@
   pytestCheckHook,
   langgraph-sdk,
   poetry-core,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "langgraph-checkpoint-duckdb";
-  version = "2.0.1";
+  version = "2.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = "checkpointduckdb==${version}";
-    hash = "sha256-wSrlFBfTcTgyE46uwv9GCyxRT1xVafgWyP2g87KUTAU=";
+    hash = "sha256-ppgViNRkkCTOGPfdB04DOnEzFgHN1KGDLLVjuwhRgNE=";
   };
 
   sourceRoot = "${src.name}/libs/checkpoint-duckdb";
@@ -49,10 +46,9 @@ buildPythonPackage rec {
   disabledTests = [ "test_basic_store_ops" ]; # depends on networking
 
   passthru = {
-    updateScript = langgraph-sdk.updateScript;
+    inherit (langgraph-sdk) updateScript;
 
-    # multiple tags confuse the bulk updater
-    skipBulkUpdate = true;
+    skipBulkUpdate = true; # Broken, see https://github.com/NixOS/nixpkgs/issues/379898
   };
 
   meta = {
