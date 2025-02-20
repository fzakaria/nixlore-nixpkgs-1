From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.fastembed: 0.5.0 -> 0.5.1
Date: Thu, 20 Feb 2025 11:26:16 +0000
Message-ID: <383628.patch.76f1d6677b69@nixpkgs.nixlore.dev>
In-Reply-To: <383628@nixpkgs.nixlore.dev>
References: <383628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383628/commits/76f1d6677b6978e514d4ab5685f06de8c69fa777
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/qdrant/fastembed/compare/refs/tags/v0.5.0...v0.5.1

Changelog: https://github.com/qdrant/fastembed/releases/tag/v0.5.1
---
 .../python-modules/fastembed/default.nix           | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/fastembed/default.nix b/pkgs/development/python-modules/fastembed/default.nix
index 2d67c7613cfa..9a16fb135e9c 100644
--- a/pkgs/development/python-modules/fastembed/default.nix
+++ b/pkgs/development/python-modules/fastembed/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
 
   # build-system
@@ -12,9 +11,9 @@
   loguru,
   mmh3,
   numpy,
-  onnx,
   onnxruntime,
   pillow,
+  py-rust-stemmers,
   pystemmer,
   requests,
   snowballstemmer,
@@ -24,16 +23,14 @@
 
 buildPythonPackage rec {
   pname = "fastembed";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "qdrant";
     repo = "fastembed";
     tag = "v${version}";
-    hash = "sha256-jroYfmcwiqrAQgQuNHMdOBWqivgSAR7yUvr2ogb3dy8=";
+    hash = "sha256-aVeQC0BooVZcbIplVRzY22ozliWW/Ts/asiInTxSBOE=";
   };
 
   build-system = [ poetry-core ];
@@ -43,9 +40,9 @@ buildPythonPackage rec {
     loguru
     mmh3
     numpy
-    onnx
     onnxruntime
     pillow
+    py-rust-stemmers
     pystemmer
     requests
     snowballstemmer
@@ -56,6 +53,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "fastembed" ];
 
   pythonRelaxDeps = [
+    "mmh3"
     "onnxruntime"
     "pillow"
   ];
@@ -66,7 +64,7 @@ buildPythonPackage rec {
   meta = {
     description = "Fast, Accurate, Lightweight Python library to make State of the Art Embedding";
     homepage = "https://github.com/qdrant/fastembed";
-    changelog = "https://github.com/qdrant/fastembed/releases/tag/${src.tag}";
+    changelog = "https://github.com/qdrant/fastembed/releases/tag/v${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ happysalada ];
     # terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
