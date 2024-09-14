From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] python312Packages.langchain-chroma: 0.1.2 -> 0.1.4
Date: Sat, 14 Sep 2024 22:19:18 +0000
Message-ID: <341921.patch.6298dbaa8f3b@nixpkgs.nixlore.dev>
In-Reply-To: <341921@nixpkgs.nixlore.dev>
References: <341921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341921/commits/6298dbaa8f3b532c73f8ad6bf95f1eb9c69ea045
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/langchain-ai/langchain/compare/refs/tags/langchain-chroma==0.1.2...langchain-chroma==0.1.4

Changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-chroma==0.1.4
---
 .../development/python-modules/langchain-chroma/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-chroma/default.nix b/pkgs/development/python-modules/langchain-chroma/default.nix
index 2331babc4d7e..d5a5a53ac90f 100644
--- a/pkgs/development/python-modules/langchain-chroma/default.nix
+++ b/pkgs/development/python-modules/langchain-chroma/default.nix
@@ -12,20 +12,22 @@
 
 buildPythonPackage rec {
   pname = "langchain-chroma";
-  version = "0.1.2";
+  version = "0.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     rev = "refs/tags/langchain-chroma==${version}";
-    hash = "sha256-PQ3bepiAqzWhQdKofQSzQKxRrwI6dxBfSNV91462aJE=";
+    hash = "sha256-pU7H8OYXa+JjdkSO36xESPI6r3xA+9cFXxeJnfpYuHc=";
   };
 
   sourceRoot = "${src.name}/libs/partners/chroma";
 
   build-system = [ poetry-core ];
 
+  pythonRelaxDeps = [ "chromadb" ];
+
   dependencies = [
     langchain-core
     chromadb
