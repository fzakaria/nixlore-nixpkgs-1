From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.typer: cleanup, switch to fetchFromGitHub
Date: Thu, 13 Mar 2025 15:32:12 +0000
Message-ID: <389535.patch.6a686fad9bfc@nixpkgs.nixlore.dev>
In-Reply-To: <389535@nixpkgs.nixlore.dev>
References: <389535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389535/commits/6a686fad9bfcb27549e13b7fd4ddf639fc4f3674
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/typer/default.nix          | 45 ++++++++++---------
 1 file changed, 25 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
index f97ce9b36a65..70e8a2eccb57 100644
--- a/pkgs/development/python-modules/typer/default.nix
+++ b/pkgs/development/python-modules/typer/default.nix
@@ -2,17 +2,25 @@
   lib,
   stdenv,
   buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  pdm-backend,
+
+  # dependencies
   click,
+  typing-extensions,
+
+  # optional-dependencies
+  rich,
+  shellingham,
+
+  # tests
   coverage,
-  fetchPypi,
-  pdm-backend,
-  procps,
   pytest-xdist,
   pytestCheckHook,
-  pythonOlder,
-  rich,
-  shellingham,
-  typing-extensions,
+  writableTmpDirAsHomeHook,
+  procps,
 }:
 
 buildPythonPackage rec {
@@ -20,11 +28,11 @@ buildPythonPackage rec {
   version = "0.15.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-qy+rR1M6gTxJ/h8WsaNw/VgZCZwAsRngYz32XyIUS6U=";
+  src = fetchFromGitHub {
+    owner = "fastapi";
+    repo = "typer";
+    tag = version;
+    hash = "sha256-9YukmX16fn5u7N9K9fUqZsAzKjio4bl70gHNmsYuQxo";
   };
 
   build-system = [ pdm-backend ];
@@ -38,8 +46,8 @@ buildPythonPackage rec {
 
   optional-dependencies = {
     standard = [
-      shellingham
       rich
+      shellingham
     ];
   };
 
@@ -48,15 +56,12 @@ buildPythonPackage rec {
       coverage # execs coverage in tests
       pytest-xdist
       pytestCheckHook
+      writableTmpDirAsHomeHook
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       procps
     ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   disabledTests =
     [
       "test_scripts"
@@ -71,11 +76,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "typer" ];
 
-  meta = with lib; {
+  meta = {
     description = "Library for building CLI applications";
     homepage = "https://typer.tiangolo.com/";
     changelog = "https://github.com/tiangolo/typer/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ winpat ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ winpat ];
   };
 }
