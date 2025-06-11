From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.jupyter-server-ydoc: pin pycrdt-websocket to 0.15.5
Date: Wed, 11 Jun 2025 07:57:51 +0000
Message-ID: <415782.patch.31ef43d0e81f@nixpkgs.nixlore.dev>
In-Reply-To: <415782@nixpkgs.nixlore.dev>
References: <415782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415782/commits/31ef43d0e81f0d29ef6bd7c045df01769c17812a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jupyter-server-ydoc/default.nix               | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jupyter-server-ydoc/default.nix b/pkgs/development/python-modules/jupyter-server-ydoc/default.nix
index 3458a6569e3e..96ac8c82f9f3 100644
--- a/pkgs/development/python-modules/jupyter-server-ydoc/default.nix
+++ b/pkgs/development/python-modules/jupyter-server-ydoc/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  fetchFromGitHub,
   buildPythonPackage,
   fetchPypi,
   hatchling,
@@ -13,6 +14,18 @@
   jupyter-collaboration,
 }:
 
+let
+  # pycrdt-websocket got breaking changes in 0.16.0 which break this package.
+  pycrdt-websocket' = pycrdt-websocket.overridePythonAttrs (rec {
+    version = "0.15.5";
+    src = fetchFromGitHub {
+      owner = "y-crdt";
+      repo = "pycrdt-websocket";
+      tag = "v${version}";
+      hash = "sha256-piNd85X5YsTAOC9frYQRDyb/DPfzZicIPJ+bEVzgOsU=";
+    };
+  });
+in
 buildPythonPackage rec {
   pname = "jupyter-server-ydoc";
   version = "2.1.0";
@@ -33,7 +46,7 @@ buildPythonPackage rec {
     jupyter-server-fileid
     jupyter-ydoc
     pycrdt
-    pycrdt-websocket
+    pycrdt-websocket'
   ];
 
   pythonImportsCheck = [ "jupyter_server_ydoc" ];
