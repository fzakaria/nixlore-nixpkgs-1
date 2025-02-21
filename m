From: "abeltavares" <abel.tavares@conti-engineering.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] updates
Date: Fri, 21 Feb 2025 10:08:42 +0000
Message-ID: <383880.patch.e8adba7f344e@nixpkgs.nixlore.dev>
In-Reply-To: <383880@nixpkgs.nixlore.dev>
References: <383880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383880/commits/e8adba7f344ebd0edaa10a3aeb887db5c03fbc8a
X-GitHub-Login: abeltavares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipenv/package.nix | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pi/pipenv/package.nix b/pkgs/by-name/pi/pipenv/package.nix
index a3605d34ab91..e2dd77df9ccc 100644
--- a/pkgs/by-name/pi/pipenv/package.nix
+++ b/pkgs/by-name/pi/pipenv/package.nix
@@ -6,6 +6,8 @@
   installShellFiles,
   pipenv,
   runCommand,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
 }:
 
 with python3.pkgs;
@@ -32,7 +34,7 @@ in
 buildPythonApplication rec {
   pname = "pipenv";
   version = "2024.4.0";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pypa";
@@ -43,10 +45,12 @@ buildPythonApplication rec {
 
   env.LC_ALL = "en_US.UTF-8";
 
+  build-system = [
+    setuptools
+  ];
+
   nativeBuildInputs = [
     installShellFiles
-    setuptools
-    wheel
   ];
 
   postPatch = ''
@@ -60,10 +64,6 @@ buildPythonApplication rec {
 
   propagatedBuildInputs = runtimeDeps python3.pkgs;
 
-  preCheck = ''
-    export HOME="$TMPDIR"
-  '';
-
   nativeCheckInputs = [
     mock
     pytestCheckHook
@@ -71,8 +71,12 @@ buildPythonApplication rec {
     pytest-cov-stub
     pytz
     requests
+    writableTmpDirAsHomeHook
+    versionCheckHook
   ];
 
+  versionCheckProgramArg = [ "--version" ];
+
   disabledTests = [
     # this test wants access to the internet
     "test_download_file"
@@ -104,10 +108,11 @@ buildPythonApplication rec {
       --fish <(_PIPENV_COMPLETE=fish_source $out/bin/pipenv)
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Python Development Workflow for Humans";
-    license = licenses.mit;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ berdario ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ berdario ];
+    mainProgram = "pipenv";
   };
 }
