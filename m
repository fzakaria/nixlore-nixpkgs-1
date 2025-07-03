From: "frenetic00" <50942055+frenetic00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformio-core: add missing dependencies and adjust path environment variable
Date: Thu, 03 Jul 2025 17:13:44 +0000
Message-ID: <422153.patch.591935a0ec5f@nixpkgs.nixlore.dev>
In-Reply-To: <422153@nixpkgs.nixlore.dev>
References: <422153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422153/commits/591935a0ec5fd18c70f32433b0f8834014c50121
X-GitHub-Login: frenetic00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../builder-prioritize-python-env-in-path.patch      | 11 +++++++++++
 pkgs/development/embedded/platformio/core.nix        | 12 +++++++++---
 2 files changed, 20 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/embedded/platformio/builder-prioritize-python-env-in-path.patch

diff --git a/pkgs/development/embedded/platformio/builder-prioritize-python-env-in-path.patch b/pkgs/development/embedded/platformio/builder-prioritize-python-env-in-path.patch
new file mode 100644
index 000000000000..f9e60ce91a20
--- /dev/null
+++ b/pkgs/development/embedded/platformio/builder-prioritize-python-env-in-path.patch
@@ -0,0 +1,11 @@
+--- a/platformio/builder/main.py
++++ b/platformio/builder/main.py
+@@ -46,6 +46,8 @@ clivars.AddVariables(
+     ("PROGRAM_ARGS",),
+ )
+ 
++os.environ["PATH"] = os.pathsep.join([os.path.dirname(get_pythonexe_path()), os.environ.get("PATH")])
++
+ DEFAULT_ENV_OPTIONS = dict(
+     tools=[
+         "ar",
diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
index e4dfae81386d..541c119f3051 100644
--- a/pkgs/development/embedded/platformio/core.nix
+++ b/pkgs/development/embedded/platformio/core.nix
@@ -32,7 +32,7 @@ buildPythonApplication rec {
 
   patches = [
     (replaceVars ./interpreter.patch {
-      interpreter = (python3Packages.python.withPackages (_: propagatedBuildInputs)).interpreter;
+      interpreter = (python3Packages.python.withPackages (_: dependencies)).interpreter;
     })
     (replaceVars ./use-local-spdx-license-list.patch {
       spdx_license_list_data = spdx-license-list-data.json;
@@ -45,6 +45,7 @@ buildPythonApplication rec {
       hash = "sha256-yq+/QHCkhAkFND11MbKFiiWT3oF1cHhgWj5JkYjwuY0=";
       revert = true;
     })
+    ./builder-prioritize-python-env-in-path.patch
   ];
 
   postPatch = ''
@@ -57,13 +58,14 @@ buildPythonApplication rec {
 
   nativeBuildInputs = [
     installShellFiles
-    setuptools
     udevCheckHook
   ];
 
+  build-system = [ setuptools ];
+
   pythonRelaxDeps = true;
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiofiles
     ajsonrpc
     bottle
@@ -71,10 +73,13 @@ buildPythonApplication rec {
     click-completion
     colorama
     git
+    intelhex
     lockfile
     marshmallow
+    pip
     pyelftools
     pyserial
+    pyyaml
     requests
     semantic-version
     setuptools
@@ -82,6 +87,7 @@ buildPythonApplication rec {
     starlette
     tabulate
     uvicorn
+    wheel
     wsproto
     zeroconf
   ]
