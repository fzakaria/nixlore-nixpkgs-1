From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/25] Avoid top-level `with ...;` in pkgs/tools/misc/parquet-tools/default.nix
Date: Tue, 26 Mar 2024 19:01:20 +0000
Message-ID: <299278.patch.7f9f0019e329@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278/commits/7f9f0019e32923f512856a4ec1f5b59219495992
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/parquet-tools/default.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/parquet-tools/default.nix b/pkgs/tools/misc/parquet-tools/default.nix
index bd35304f3cf1..d504dca0cd12 100644
--- a/pkgs/tools/misc/parquet-tools/default.nix
+++ b/pkgs/tools/misc/parquet-tools/default.nix
@@ -3,7 +3,23 @@
 , python3Packages
 }:
 
-with python3Packages;
+let
+  inherit (python3Packages)
+    boto3
+    buildPythonApplication
+    colorama
+    halo
+    moto
+    pandas
+    poetry-core
+    pyarrow
+    pytestCheckHook
+    pytest-mock
+    pythonRelaxDepsHook
+    tabulate
+    thrift
+    ;
+in
 
 buildPythonApplication rec {
   pname = "parquet-tools";
