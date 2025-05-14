From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_vectorcode:_0.5.6_=E2=86=92_0.6.7_https://github.co?= =?utf-8?q?m/Davidyz/VectorCode/releases/tag/0.6.7?=
Date: Wed, 14 May 2025 19:26:47 +0000
Message-ID: <407134.patch.455ec9067d8e@nixpkgs.nixlore.dev>
In-Reply-To: <407134@nixpkgs.nixlore.dev>
References: <407134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407134/commits/455ec9067d8e6f0c607e531931299def7a3fb2cc
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectorcode/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index 51d941d15c08..7c86b426cec2 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "vectorcode";
-  version = "0.5.6";
+  version = "0.6.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Davidyz";
     repo = "VectorCode";
     tag = version;
-    hash = "sha256-paFUgPf8zTtMli0qh2bXjnmny2bDQxDwWE03yn0rWUY=";
+    hash = "sha256-BDDvALeQSBVld2gEmcnlpf3GDpdEs64nFyE6cNKpeww=";
   };
 
   build-system = with python3Packages; [
@@ -27,7 +27,9 @@ python3Packages.buildPythonApplication rec {
     with python3Packages;
     [
       chromadb
+      colorlog
       httpx
+      json5
       numpy
       pathspec
       psutil
@@ -78,6 +80,8 @@ python3Packages.buildPythonApplication rec {
     # Require internet access
     "test_get_embedding_function"
     "test_get_embedding_function_fallback"
+    "test_get_reranker"
+    "test_supported_rerankers_initialization"
   ];
 
   meta = {
