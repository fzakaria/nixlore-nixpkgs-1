From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] python312Packages.coiled: init at 1.79.2
Date: Sat, 15 Mar 2025 12:44:01 +0000
Message-ID: <390122.patch.44184e54bdce@nixpkgs.nixlore.dev>
In-Reply-To: <390122@nixpkgs.nixlore.dev>
References: <390122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390122/commits/44184e54bdce673bb9bc0e004b69bcc6e1ec0070
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 213b94958dc1f790f58d7f884b3249ffb155115d)
---
 .../python-modules/coiled/default.nix         | 99 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 101 insertions(+)
 create mode 100644 pkgs/development/python-modules/coiled/default.nix

diff --git a/pkgs/development/python-modules/coiled/default.nix b/pkgs/development/python-modules/coiled/default.nix
new file mode 100644
index 000000000000..2787a9a755e5
--- /dev/null
+++ b/pkgs/development/python-modules/coiled/default.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  hatchling,
+  hatch-vcs,
+
+  # dependencies
+  aiohttp,
+  backoff,
+  bokeh,
+  boto3,
+  click,
+  dask,
+  distributed,
+  fabric,
+  filelock,
+  gilknocker,
+  httpx,
+  importlib-metadata,
+  invoke,
+  ipywidgets,
+  jmespath,
+  jsondiff,
+  paramiko,
+  pip,
+  pip-requirements-parser,
+  prometheus-client,
+  rich,
+  toml,
+  typing-extensions,
+  wheel,
+
+  # tests
+  versionCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "coiled";
+  version = "1.79.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-PRBmM0YN2MPHRMzDmV9nYhP+Jr0tOxkXgHDnW8pN9ug=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    aiohttp
+    backoff
+    bokeh
+    boto3
+    click
+    dask
+    distributed
+    fabric
+    filelock
+    gilknocker
+    httpx
+    importlib-metadata
+    invoke
+    ipywidgets
+    jmespath
+    jsondiff
+    paramiko
+    pip
+    pip-requirements-parser
+    prometheus-client
+    rich
+    toml
+    typing-extensions
+    wheel
+  ];
+
+  pythonImportsCheck = [
+    "coiled"
+  ];
+
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = [ "--version" ];
+
+  meta = {
+    description = "Python client for coiled.io dask clusters";
+    homepage = "https://www.coiled.io/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ daspk04 ];
+    mainProgram = "coiled";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 96e7427c0324..96af9ef7c1d6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2474,6 +2474,8 @@ self: super: with self; {
 
   cogapp = callPackage ../development/python-modules/cogapp { };
 
+  coiled = callPackage ../development/python-modules/coiled { };
+
   coinmetrics-api-client = callPackage ../development/python-modules/coinmetrics-api-client { };
 
   colanderalchemy = callPackage ../development/python-modules/colanderalchemy { };
