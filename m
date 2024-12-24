From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.langchain-mongodb: fix build
Date: Tue, 24 Dec 2024 16:42:10 +0000
Message-ID: <367958.patch.1085d73012e1@nixpkgs.nixlore.dev>
In-Reply-To: <367958@nixpkgs.nixlore.dev>
References: <367958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367958/commits/1085d73012e1d55823fd95887e1731b12549e066
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-mongodb/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-mongodb/default.nix b/pkgs/development/python-modules/langchain-mongodb/default.nix
index 0c1422bbeb59..78a3a9b06431 100644
--- a/pkgs/development/python-modules/langchain-mongodb/default.nix
+++ b/pkgs/development/python-modules/langchain-mongodb/default.nix
@@ -36,6 +36,10 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
+  pythonRelaxDeps = [
+    "numpy"
+  ];
+
   dependencies = [
     langchain-core
     numpy
