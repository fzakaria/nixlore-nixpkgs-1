From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mlflow-server: format
Date: Mon, 07 Oct 2024 14:57:36 +0000
Message-ID: <347104.patch.8e03a09b7606@nixpkgs.nixlore.dev>
In-Reply-To: <347104@nixpkgs.nixlore.dev>
References: <347104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347104/commits/8e03a09b7606eacf4bd3b645da455c126987a695
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mlflow-server/default.nix | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/mlflow-server/default.nix b/pkgs/servers/mlflow-server/default.nix
index 4e0d90e5dd6b..82ac934dc888 100644
--- a/pkgs/servers/mlflow-server/default.nix
+++ b/pkgs/servers/mlflow-server/default.nix
@@ -1,9 +1,9 @@
-{ python3Packages, writers}:
+{ python3Packages, writers }:
 
 let
   py = python3Packages;
 
-  gunicornScript = writers.writePython3 "gunicornMlflow" {} ''
+  gunicornScript = writers.writePython3 "gunicornMlflow" { } ''
     import re
     import sys
     from gunicorn.app.wsgiapp import run
@@ -12,25 +12,28 @@ let
         sys.exit(run())
   '';
 in
-py.toPythonApplication
-  (py.mlflow.overridePythonAttrs(old: {
+py.toPythonApplication (
+  py.mlflow.overridePythonAttrs (old: {
 
     propagatedBuildInputs = old.dependencies ++ [
       py.boto3
       py.mysqlclient
     ];
 
-    postPatch = (old.postPatch or "") + ''
-      cat mlflow/utils/process.py
+    postPatch =
+      (old.postPatch or "")
+      + ''
+        cat mlflow/utils/process.py
 
-      substituteInPlace mlflow/utils/process.py --replace-fail \
-        "process = subprocess.Popen(" \
-        "cmd[0]='${gunicornScript}'; process = subprocess.Popen("
-    '';
+        substituteInPlace mlflow/utils/process.py --replace-fail \
+          "process = subprocess.Popen(" \
+          "cmd[0]='${gunicornScript}'; process = subprocess.Popen("
+      '';
 
     postInstall = ''
       gpath=$out/bin/gunicornMlflow
       cp ${gunicornScript} $gpath
       chmod 555 $gpath
     '';
-}))
+  })
+)
