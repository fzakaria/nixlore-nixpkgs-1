From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vectorcode: pin chromadb at 0.6.3
Date: Wed, 18 Jun 2025 02:44:55 +0000
Message-ID: <417720.patch.18830986a55b@nixpkgs.nixlore.dev>
In-Reply-To: <417720@nixpkgs.nixlore.dev>
References: <417720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417720/commits/18830986a55be1c2e437f581fc0ea224f160027c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectorcode/package.nix | 54 +++++++++++++++++++++++---
 1 file changed, 48 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index a8c776fc62af..449391e5807c 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -1,14 +1,56 @@
 {
   lib,
-  python3Packages,
+  cargo,
   fetchFromGitHub,
   installShellFiles,
+  pkg-config,
+  protobuf,
+  python3,
+  rustc,
+  rustPlatform,
   versionCheckHook,
 
   lspSupport ? true,
 }:
 
-python3Packages.buildPythonApplication rec {
+let
+  python = python3.override {
+    packageOverrides = self: super: {
+      # https://github.com/Davidyz/VectorCode/pull/36
+      chromadb = super.chromadb.overridePythonAttrs (old: rec {
+        version = "0.6.3";
+        src = fetchFromGitHub {
+          owner = "chroma-core";
+          repo = "chroma";
+          tag = version;
+          hash = "sha256-yvAX8buETsdPvMQmRK5+WFz4fVaGIdNlfhSadtHwU5U=";
+        };
+        cargoDeps = rustPlatform.fetchCargoVendor {
+          pname = "chromadb";
+          inherit version src;
+          hash = "sha256-lHRBXJa/OFNf4x7afEJw9XcuDveTBIy3XpQ3+19JXn4=";
+        };
+        postPatch = null;
+        build-system = with self; [
+          setuptools
+          setuptools-scm
+        ];
+        nativeBuildInputs = [
+          cargo
+          pkg-config
+          protobuf
+          rustc
+          rustPlatform.cargoSetupHook
+        ];
+        dependencies = old.dependencies ++ [
+          self.chroma-hnswlib
+        ];
+        doCheck = false;
+      });
+    };
+  };
+in
+python.pkgs.buildPythonApplication rec {
   pname = "vectorcode";
   version = "0.6.10";
   pyproject = true;
@@ -20,12 +62,12 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-k9YpsVFV1HkIIIFPB7Iz7Jar+lY5vK6gpzNIlX55ZDY=";
   };
 
-  build-system = with python3Packages; [
+  build-system = with python.pkgs; [
     pdm-backend
   ];
 
   dependencies =
-    with python3Packages;
+    with python.pkgs;
     [
       chromadb
       colorlog
@@ -44,7 +86,7 @@ python3Packages.buildPythonApplication rec {
     ]
     ++ lib.optionals lspSupport optional-dependencies.lsp;
 
-  optional-dependencies = with python3Packages; {
+  optional-dependencies = with python.pkgs; {
     intel = [
       openvino
       optimum
@@ -77,7 +119,7 @@ python3Packages.buildPythonApplication rec {
       installShellFiles
       versionCheckHook
     ]
-    ++ (with python3Packages; [
+    ++ (with python.pkgs; [
       mcp
       pygls
       pytestCheckHook
