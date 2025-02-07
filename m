From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.gguf: add sentencepiece dependency
Date: Fri, 07 Feb 2025 12:14:47 +0000
Message-ID: <380068.patch.468dbb51600b@nixpkgs.nixlore.dev>
In-Reply-To: <380068@nixpkgs.nixlore.dev>
References: <380068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380068/commits/468dbb51600b7eae629c18701b96626721297b9b
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gguf/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gguf/default.nix b/pkgs/development/python-modules/gguf/default.nix
index fee4e6f1ecb6..5353a2b618f5 100644
--- a/pkgs/development/python-modules/gguf/default.nix
+++ b/pkgs/development/python-modules/gguf/default.nix
@@ -2,11 +2,12 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  pythonOlder,
   numpy,
   poetry-core,
-  pythonOlder,
-  tqdm,
   pyyaml,
+  sentencepiece,
+  tqdm,
 }:
 buildPythonPackage rec {
   pname = "gguf";
@@ -23,10 +24,13 @@ buildPythonPackage rec {
   dependencies = [
     numpy
     poetry-core
-    tqdm
     pyyaml
+    sentencepiece
+    tqdm
   ];
 
+  pythonImportsCheck = [ "gguf" ];
+
   meta = with lib; {
     description = "Module for writing binary files in the GGUF format";
     homepage = "https://ggml.ai/";
