From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.duckdb-engine: disable tests that break only under nixpkgs-review
Date: Fri, 27 Jun 2025 20:23:03 +0000
Message-ID: <420629.patch.b67eea736b87@nixpkgs.nixlore.dev>
In-Reply-To: <420629@nixpkgs.nixlore.dev>
References: <420629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420629/commits/b67eea736b87a6e42f9a99171d0337e975060933
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/duckdb-engine/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/duckdb-engine/default.nix b/pkgs/development/python-modules/duckdb-engine/default.nix
index e45d274b666e..61ffd36874a8 100644
--- a/pkgs/development/python-modules/duckdb-engine/default.nix
+++ b/pkgs/development/python-modules/duckdb-engine/default.nix
@@ -77,6 +77,12 @@ buildPythonPackage rec {
     # user agent not available in nixpkgs
     "test_user_agent"
     "test_user_agent_with_custom_user_agent"
+
+    # Fail under nixpkgs-review in the sandbox due to "missing tables"
+    "test_get_columns"
+    "test_get_foreign_keys"
+    "test_get_check_constraints"
+    "test_get_unique_constraints"
   ];
 
   pythonImportsCheck = [ "duckdb_engine" ];
