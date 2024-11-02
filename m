From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] python312Packages.jupyter-collaboration: 2.1.4 -> 3.0.0
Date: Sat, 02 Nov 2024 01:06:55 +0000
Message-ID: <353035.patch.9a7f31fffb87@nixpkgs.nixlore.dev>
In-Reply-To: <353035@nixpkgs.nixlore.dev>
References: <353035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353035/commits/9a7f31fffb87504ee4a6c4054e0b53d9b8e82e60
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jupyterlab/jupyter_collaboration/blob/v3.0.0/CHANGELOG.md
---
 .../jupyter-collaboration/default.nix         | 57 +++++--------------
 .../jupyter-collaboration/test.nix            | 39 +++++++++++++
 2 files changed, 52 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/development/python-modules/jupyter-collaboration/test.nix

diff --git a/pkgs/development/python-modules/jupyter-collaboration/default.nix b/pkgs/development/python-modules/jupyter-collaboration/default.nix
index 0489550cfc68..4f6e29fee66d 100644
--- a/pkgs/development/python-modules/jupyter-collaboration/default.nix
+++ b/pkgs/development/python-modules/jupyter-collaboration/default.nix
@@ -4,73 +4,42 @@
   fetchPypi,
 
   # build-system
-  hatch-jupyter-builder,
-  hatch-nodejs-version,
   hatchling,
-  jupyterlab,
 
   # dependencies
-  jsonschema,
-  jupyter-events,
-  jupyter-server,
-  jupyter-server-fileid,
-  jupyter-ydoc,
-  pycrdt,
-  pycrdt-websocket,
+  jupyter-collaboration-ui,
+  jupyter-docprovider,
+  jupyter-server-ydoc,
 
   # tests
-  pytest-jupyter,
-  pytestCheckHook,
-  websockets,
+  callPackage,
 }:
 
 buildPythonPackage rec {
   pname = "jupyter-collaboration";
-  version = "2.1.4";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "jupyter_collaboration";
     inherit version;
-    hash = "sha256-YT3wrTQ8imuTK8zeJbwscHtawtqspf1oItGzMMfg5io=";
+    hash = "sha256-eewAsh/EI8DV4FNWgjEhT61RUbaYE6suOAny4bf1CCw=";
   };
 
-  postPatch = ''
-    sed -i "/^timeout/d" pyproject.toml
-  '';
-
-  build-system = [
-    hatch-jupyter-builder
-    hatch-nodejs-version
-    hatchling
-    jupyterlab
-  ];
+  build-system = [ hatchling ];
 
   dependencies = [
-    jsonschema
-    jupyter-events
-    jupyter-server
-    jupyter-server-fileid
-    jupyter-ydoc
-    pycrdt
-    pycrdt-websocket
-  ];
-
-  nativeCheckInputs = [
-    pytest-jupyter
-    pytestCheckHook
-    websockets
+    jupyter-collaboration-ui
+    jupyter-docprovider
+    jupyter-server-ydoc
   ];
 
   pythonImportsCheck = [ "jupyter_collaboration" ];
 
-  preCheck = ''
-    export HOME=$TEMP
-  '';
-
-  pytestFlagsArray = [ "-Wignore::DeprecationWarning" ];
+  # no tests
+  doCheck = false;
 
-  __darwinAllowLocalNetworking = true;
+  passthru.tests = callPackage ./test.nix { };
 
   meta = {
     description = "JupyterLab Extension enabling Real-Time Collaboration";
diff --git a/pkgs/development/python-modules/jupyter-collaboration/test.nix b/pkgs/development/python-modules/jupyter-collaboration/test.nix
new file mode 100644
index 000000000000..044b923a723d
--- /dev/null
+++ b/pkgs/development/python-modules/jupyter-collaboration/test.nix
@@ -0,0 +1,39 @@
+{
+  stdenvNoCC,
+  fetchFromGitHub,
+  jupyter-collaboration,
+  pytest-jupyter,
+  pytestCheckHook,
+  websockets,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "jupyter-collaboration-test";
+  inherit (jupyter-collaboration) version;
+
+  src = fetchFromGitHub {
+    owner = "jupyterlab";
+    repo = "jupyter-collaboration";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-6hDYB1uC0WraB37s9EKLJF7jyFu0B3xLocuLYyKj4hs=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "timeout = 300" ""
+  '';
+
+  installPhase = ''
+    touch $out
+  '';
+
+  env.HOME = "$TMPDIR";
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    jupyter-collaboration
+    pytest-jupyter
+    pytestCheckHook
+    websockets
+  ];
+})
