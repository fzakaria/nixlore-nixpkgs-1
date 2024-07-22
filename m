From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] pyhton3Packages.databricks-sql-connector: Add patch to fix pandas support
Date: Mon, 22 Jul 2024 11:28:29 +0000
Message-ID: <329134.patch.b87a8f482edf@nixpkgs.nixlore.dev>
In-Reply-To: <329134@nixpkgs.nixlore.dev>
References: <329134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329134/commits/b87a8f482edff17d73d39c89b433cdcc824e55ed
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/databricks-sql-connector/default.nix  | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/databricks-sql-connector/default.nix b/pkgs/development/python-modules/databricks-sql-connector/default.nix
index 869ef8d4a76d..b48284aae321 100644
--- a/pkgs/development/python-modules/databricks-sql-connector/default.nix
+++ b/pkgs/development/python-modules/databricks-sql-connector/default.nix
@@ -16,6 +16,7 @@
   thrift,
   requests,
   urllib3,
+  fetchpatch,
 }:
 
 buildPythonPackage rec {
@@ -32,6 +33,14 @@ buildPythonPackage rec {
     hash = "sha256-a3OeKJ3c2UCClsPMah7iJY2YvIVLfHmmBuHAx8vdXZs=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-pandas.patch";
+      url = "https://patch-diff.githubusercontent.com/raw/databricks/databricks-sql-python/pull/416.patch";
+      sha256 = "sha256-sNCp8xSSmKP2yNzDK4wyWC5Hoe574AeHnKTeNcIxaek=";
+    })
+  ];
+
   pythonRelaxDeps = [
     "pyarrow"
   ];
