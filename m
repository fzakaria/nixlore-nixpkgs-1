From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dbx: 0.8.18 -> 0.8.19
Date: Fri, 07 Mar 2025 11:03:45 +0000
Message-ID: <387872.patch.a75eb90fd8dc@nixpkgs.nixlore.dev>
In-Reply-To: <387872@nixpkgs.nixlore.dev>
References: <387872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387872/commits/a75eb90fd8dc71460f35a081d16623db36975bd2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/databrickslabs/dbx/compare/refs/tags/v0.8.18...v0.8.19

Changelog: https://github.com/databrickslabs/dbx/blob/v0.8.19/CHANGELOG.md
---
 pkgs/by-name/db/dbx/package.nix | 109 +++++++++++++++++++++-----------
 1 file changed, 72 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/db/dbx/package.nix b/pkgs/by-name/db/dbx/package.nix
index 2590c12dd31d..2864b1acb388 100644
--- a/pkgs/by-name/db/dbx/package.nix
+++ b/pkgs/by-name/db/dbx/package.nix
@@ -1,39 +1,86 @@
 {
   lib,
-  fetchFromGitHub,
-  git,
+  stdenv,
   python3,
+  fetchFromGitHub,
+
+  # tests
+  addBinToPathHook,
+  gitMinimal,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 let
   python = python3.override {
     self = python;
-    packageOverrides = self: super: { pydantic = super.pydantic_1; };
+    packageOverrides = self: super: {
+      pydantic = super.pydantic_1;
+
+      # python-on-whales is the only aiohttp dependency that is incompatible with pydantic_1
+      # Override aiohttp to remove this dependency
+      aiohttp = super.aiohttp.overridePythonAttrs (old: {
+        # Remove python-on-whales from nativeCheckInputs
+        nativeCheckInputs = lib.filter (p: (p.pname or "") != "python-on-whales") old.nativeCheckInputs;
+
+        disabledTestPaths = [
+          # Requires python-on-whales
+          "tests/autobahn/test_autobahn.py"
+        ] ++ (old.disabledTestPaths or [ ]);
+      });
+
+      databricks-sdk = super.databricks-sdk.overridePythonAttrs (old: {
+        # Tests require langchain-openai which is incompatible with pydantic_1
+        doCheck = false;
+      });
+    };
   };
 in
 python.pkgs.buildPythonApplication rec {
   pname = "dbx";
-  version = "0.8.18";
+  version = "0.8.19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "databrickslabs";
     repo = "dbx";
     tag = "v${version}";
-    hash = "sha256-5qjEABNTSUD9I2uAn49HQ4n+gbAcmfnqS4Z2M9MvFXQ=";
+    hash = "sha256-DNVJcCDHyWCorTxNN6RR6TWNF2MrysXT44UbwegROTU=";
   };
 
+  postPatch = ''
+    # Probably a typo
+      substituteInPlace src/dbx/custom.py \
+        --replace-fail "_make_rich_rext" "_make_rich_text"
+
+    # dbx pins an old version of typer.
+    # In newer versions of typer, `callback` does not accept the 'name' argument anymore.
+    substituteInPlace src/dbx/cli.py \
+      --replace-fail 'name="dbx",' ""
+
+    # Fixes: TypeError: 'NoneType' object is not iterable
+    substituteInPlace src/dbx/utils/common.py \
+      --replace-fail \
+        '[t.split("=") for t in multiple_argument]' \
+        '[t.split("=") for t in multiple_argument] if multiple_argument else []'
+  '';
+
   pythonRelaxDeps = [
     "cryptography"
     "databricks-cli"
+    "pydantic"
     "rich"
+    "tenacity"
     "typer"
   ];
 
   pythonRemoveDeps = [ "mlflow-skinny" ];
 
-  build-system = with python.pkgs; [ setuptools ];
+  build-system = with python.pkgs; [
+    hatch-vcs
+    hatchling
+  ];
 
-  propagatedBuildInputs = with python.pkgs; [
+  dependencies = with python.pkgs; [
     aiohttp
     click
     cookiecutter
@@ -47,12 +94,13 @@ python.pkgs.buildPythonApplication rec {
     requests
     retry
     rich
+    setuptools
     tenacity
     typer
     watchdog
   ];
 
-  optional-dependencies = with python3.pkgs; {
+  optional-dependencies = with python.pkgs; {
     aws = [ boto3 ];
     azure = [
       azure-storage-blob
@@ -62,20 +110,20 @@ python.pkgs.buildPythonApplication rec {
   };
 
   nativeCheckInputs =
-    [ git ]
-    ++ (with python3.pkgs; [
+    [
+      addBinToPathHook
+      gitMinimal
+      versionCheckHook
+      writableTmpDirAsHomeHook
+    ]
+    ++ (with python.pkgs; [
       pytest-asyncio
       pytest-mock
       pytest-timeout
+      pytest-xdist
       pytestCheckHook
     ]);
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-    export PATH="$PATH:$out/bin"
-  '';
-
-  pytestFlagsArray = [ "tests/unit" ];
+  versionCheckProgramArg = "--version";
 
   disabledTests = [
     # Fails because of dbfs CLI wrong call
@@ -85,32 +133,19 @@ python.pkgs.buildPythonApplication rec {
     "test_python_basic_sanity_check"
   ];
 
-  disabledTestPaths = [
-    "tests/unit/api/"
-    "tests/unit/api/test_build.py"
-    "tests/unit/api/test_destroyer.py"
-    "tests/unit/api/test_jinja.py"
-    "tests/unit/commands/test_configure.py"
-    "tests/unit/commands/test_deploy_jinja_variables_file.py"
-    "tests/unit/commands/test_deploy.py"
-    "tests/unit/commands/test_destroy.py"
-    "tests/unit/commands/test_execute.py"
-    "tests/unit/commands/test_help.py"
-    "tests/unit/commands/test_launch.py"
-    "tests/unit/models/test_deployment.py"
-    "tests/unit/models/test_destroyer.py"
-    "tests/unit/models/test_task.py"
-    "tests/unit/sync/test_commands.py"
-    "tests/unit/utils/test_common.py"
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # ERROR fsevents:fsevents.py:310 Unhandled exception in FSEventsEmitter
+    # SystemError: Cannot start fsevents stream. Use a kqueue or polling observer instead.
+    "tests/unit/sync/test_event_handler.py"
   ];
 
   pythonImportsCheck = [ "dbx" ];
 
-  meta = with lib; {
+  meta = {
     description = "CLI tool for advanced Databricks jobs management";
     homepage = "https://github.com/databrickslabs/dbx";
     changelog = "https://github.com/databrickslabs/dbx/blob/v${version}/CHANGELOG.md";
-    license = licenses.databricks-dbx;
-    maintainers = with maintainers; [ GuillaumeDesforges ];
+    license = lib.licenses.databricks-dbx;
+    maintainers = with lib.maintainers; [ GuillaumeDesforges ];
   };
 }
