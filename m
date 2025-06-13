From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.duckdb-engine: 0.15.0 -> 0.17.0
Date: Fri, 13 Jun 2025 19:04:49 +0000
Message-ID: <416520.patch.dc23d2066ec9@nixpkgs.nixlore.dev>
In-Reply-To: <416520@nixpkgs.nixlore.dev>
References: <416520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416520/commits/dc23d2066ec945617d4c01b7e36806ffb4c840c3
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/Mause/duckdb_engine/releases/tag/v0.17.0

diff: https://github.com/Mause/duckdb_engine/compare/v0.15.0...v0.17.0
---
 pkgs/development/python-modules/duckdb-engine/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/duckdb-engine/default.nix b/pkgs/development/python-modules/duckdb-engine/default.nix
index 9cef8f97eb50..e45d274b666e 100644
--- a/pkgs/development/python-modules/duckdb-engine/default.nix
+++ b/pkgs/development/python-modules/duckdb-engine/default.nix
@@ -11,12 +11,12 @@
   sqlalchemy,
 
   # testing
+  fsspec,
   hypothesis,
   pandas,
   pyarrow,
   pytest-remotedata,
   pytestCheckHook,
-  python,
   pythonAtLeast,
   pythonOlder,
   snapshottest,
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "duckdb-engine";
-  version = "0.15.0";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "duckdb_engine";
     owner = "Mause";
     tag = "v${version}";
-    hash = "sha256-mxv6xYO31MDzHvIf7Zk+kFtm6fX3x3AaJNn7RhvJ2fY=";
+    hash = "sha256-AhYCiIhi7jMWKIdDwZZ8MgfDg3F02/jooGLOp6E+E5g=";
   };
 
   build-system = [ poetry-core ];
@@ -50,6 +50,7 @@ buildPythonPackage rec {
 
   checkInputs =
     [
+      fsspec
       hypothesis
       pandas
       pyarrow
