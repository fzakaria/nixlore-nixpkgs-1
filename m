From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.langchain-chroma: fix build
Date: Tue, 24 Dec 2024 19:10:09 +0000
Message-ID: <367984.patch.1164f2246109@nixpkgs.nixlore.dev>
In-Reply-To: <367984@nixpkgs.nixlore.dev>
References: <367984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367984/commits/1164f22461091d5b985f328aad3f1c055c6c058e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-chroma/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/langchain-chroma/default.nix b/pkgs/development/python-modules/langchain-chroma/default.nix
index 1ec6ce71ed5d..939759afb2b4 100644
--- a/pkgs/development/python-modules/langchain-chroma/default.nix
+++ b/pkgs/development/python-modules/langchain-chroma/default.nix
@@ -28,7 +28,10 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
-  pythonRelaxDeps = [ "chromadb" ];
+  pythonRelaxDeps = [
+    "chromadb"
+    "numpy"
+  ];
 
   dependencies = [
     langchain-core
