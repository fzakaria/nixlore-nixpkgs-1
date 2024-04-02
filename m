From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parquet-tools: disable tests
Date: Tue, 02 Apr 2024 19:46:19 +0000
Message-ID: <301032.patch.cebeada16057@nixpkgs.nixlore.dev>
In-Reply-To: <301032@nixpkgs.nixlore.dev>
References: <301032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301032/commits/cebeada16057ea11e1bde41fd4d3842fb03e334a
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're incompatible with moto >= 5, so the build entirely fails.
---
 pkgs/tools/misc/parquet-tools/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/misc/parquet-tools/default.nix b/pkgs/tools/misc/parquet-tools/default.nix
index bd35304f3cf1..2b4643dcc224 100644
--- a/pkgs/tools/misc/parquet-tools/default.nix
+++ b/pkgs/tools/misc/parquet-tools/default.nix
@@ -60,6 +60,10 @@ buildPythonApplication rec {
     "test_excute_simple"
   ];
 
+  # incompatible with moto 5
+  # https://github.com/ktrueda/parquet-tools/issues/54
+  doCheck = false;
+
   pythonImportsCheck = [
     "parquet_tools"
   ];
