From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] python312Packages.jupyterlab: 4.2.5 -> 4.3.4
Date: Sat, 18 Jan 2025 09:01:40 +0000
Message-ID: <374760.patch.1cf71b0533be@nixpkgs.nixlore.dev>
In-Reply-To: <374760@nixpkgs.nixlore.dev>
References: <374760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374760/commits/1cf71b0533be4cf57321fba81d333c38f5d47bdc
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jupyterlab/jupyterlab/blob/v4.3.4/CHANGELOG.md
---
 .../python-modules/jupyterlab/default.nix     | 46 +++++++++++--------
 1 file changed, 27 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterlab/default.nix b/pkgs/development/python-modules/jupyterlab/default.nix
index 8105bf1ebc6f..119d1decc47b 100644
--- a/pkgs/development/python-modules/jupyterlab/default.nix
+++ b/pkgs/development/python-modules/jupyterlab/default.nix
@@ -6,29 +6,32 @@
   hatchling,
   async-lru,
   httpx,
-  packaging,
-  tornado,
+  importlib-metadata,
   ipykernel,
+  jinja2,
   jupyter-core,
   jupyter-lsp,
-  jupyterlab-server,
   jupyter-server,
+  jupyterlab-server,
   notebook-shim,
-  jinja2,
+  packaging,
+  setuptools,
   tomli,
+  tornado,
+  traitlets,
   pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "jupyterlab";
-  version = "4.2.5";
+  version = "4.3.4";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-rn86G4y4i09VAJznn6fAb5nXDNY2Ae5KqRgV0FT0b3U=";
+    hash = "sha256-8LubCaBHZuNCPMzC/CMWmqL/7c34cT6eD7M8rAtoWdA=";
   };
 
   build-system = [
@@ -36,19 +39,24 @@ buildPythonPackage rec {
     hatchling
   ];
 
-  dependencies = [
-    async-lru
-    httpx
-    packaging
-    tornado
-    ipykernel
-    jupyter-core
-    jupyter-lsp
-    jupyterlab-server
-    jupyter-server
-    notebook-shim
-    jinja2
-  ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
+  dependencies =
+    [
+      async-lru
+      httpx
+      ipykernel
+      jinja2
+      jupyter-core
+      jupyter-lsp
+      jupyter-server
+      jupyterlab-server
+      notebook-shim
+      packaging
+      setuptools
+      tornado
+      traitlets
+    ]
+    ++ lib.optionals (pythonOlder "3.11") [ tomli ]
+    ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
 
   makeWrapperArgs = [
     "--set"
