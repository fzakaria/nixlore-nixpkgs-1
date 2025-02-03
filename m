From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.agate-sql: disable crate integration test
Date: Mon, 03 Feb 2025 12:16:27 +0000
Message-ID: <379085.patch.c1bd83ece774@nixpkgs.nixlore.dev>
In-Reply-To: <379085@nixpkgs.nixlore.dev>
References: <379085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379085/commits/c1bd83ece77429ac407a1bfd8885d018800b277b
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/agate-sql/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/agate-sql/default.nix b/pkgs/development/python-modules/agate-sql/default.nix
index 5d63ef863e3d..4344140b1d32 100644
--- a/pkgs/development/python-modules/agate-sql/default.nix
+++ b/pkgs/development/python-modules/agate-sql/default.nix
@@ -28,13 +28,17 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    crate
     geojson
     pytestCheckHook
   ];
 
   pythonImportsCheck = [ "agatesql" ];
 
+  disabledTests = [
+    # requires crate (sqlalchemy-cratedb)
+    "test_to_sql_create_statement_with_dialects"
+  ];
+
   meta = with lib; {
     description = "Adds SQL read/write support to agate";
     homepage = "https://github.com/wireservice/agate-sql";
