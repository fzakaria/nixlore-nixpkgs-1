From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python312Packages.jupyter-server-ydoc: init at 1.0.0
Date: Sat, 02 Nov 2024 01:06:54 +0000
Message-ID: <353035.patch.627c69bef1f1@nixpkgs.nixlore.dev>
In-Reply-To: <353035@nixpkgs.nixlore.dev>
References: <353035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353035/commits/627c69bef1f1350c72efaeb9a31f0c0039eb4203
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jupyterlab/jupyter-collaboration/tree/main/projects/jupyter-server-ydoc
---
 .../jupyter-server-ydoc/default.nix           | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/jupyter-server-ydoc/default.nix

diff --git a/pkgs/development/python-modules/jupyter-server-ydoc/default.nix b/pkgs/development/python-modules/jupyter-server-ydoc/default.nix
new file mode 100644
index 000000000000..1e988383621b
--- /dev/null
+++ b/pkgs/development/python-modules/jupyter-server-ydoc/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  jsonschema,
+  jupyter-events,
+  jupyter-server,
+  jupyter-server-fileid,
+  jupyter-ydoc,
+  pycrdt,
+  pycrdt-websocket,
+  jupyter-collaboration,
+}:
+
+buildPythonPackage rec {
+  pname = "jupyter-server-ydoc";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "jupyter_server_ydoc";
+    inherit version;
+    hash = "sha256-MBdSTB2gaIFbdIyPHr5+wI7aBH/Fl85ywSWxgAmjkek=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    jsonschema
+    jupyter-events
+    jupyter-server
+    jupyter-server-fileid
+    jupyter-ydoc
+    pycrdt
+    pycrdt-websocket
+  ];
+
+  pythonImportsCheck = [ "jupyter_server_ydoc" ];
+
+  # no tests
+  doCheck = false;
+
+  passthru.tests = jupyter-collaboration.tests;
+
+  meta = {
+    description = "Jupyter-server extension integrating collaborative shared models";
+    homepage = "https://github.com/jupyterlab/jupyter-collaboration/tree/main/projects/jupyter-server-ydoc";
+    license = lib.licenses.bsd3;
+    maintainers = lib.teams.jupyter.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 14b6da712c8c..7a756d262b26 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6658,6 +6658,8 @@ self: super: with self; {
 
   jupyter-server-terminals = callPackage ../development/python-modules/jupyter-server-terminals { };
 
+  jupyter-server-ydoc = callPackage ../development/python-modules/jupyter-server-ydoc { };
+
   jupyter-ui-poll = callPackage ../development/python-modules/jupyter-ui-poll { };
 
   jupyter-ydoc = callPackage ../development/python-modules/jupyter-ydoc { };
