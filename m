From: "happysalada\" (aider)" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] feat: Add React frontend build and dependencies to gpt-researcher Nix package
Date: Sat, 14 Sep 2024 22:42:54 +0000
Message-ID: <341928.patch.c1305f9cd0b5@nixpkgs.nixlore.dev>
In-Reply-To: <341928@nixpkgs.nixlore.dev>
References: <341928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341928/commits/c1305f9cd0b54d45d582e3c8d5653f2dbf87b481
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpt-researcher/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/gp/gpt-researcher/package.nix b/pkgs/by-name/gp/gpt-researcher/package.nix
index b5220352c8d5..0b90b35937a1 100644
--- a/pkgs/by-name/gp/gpt-researcher/package.nix
+++ b/pkgs/by-name/gp/gpt-researcher/package.nix
@@ -2,6 +2,8 @@
   lib,
   python3,
   fetchFromGitHub,
+  nodejs,
+  nodePackages,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -20,6 +22,11 @@ python3.pkgs.buildPythonApplication rec {
     python3.pkgs.poetry-core
   ];
 
+  nativeBuildInputs = [
+    nodejs
+    nodePackages.npm
+  ];
+
   dependencies = with python3.pkgs; [
     aiofiles
     arxiv
@@ -46,13 +53,24 @@ python3.pkgs.buildPythonApplication rec {
     python-multipart
     pyyaml
     requests
+    selenium
     sqlalchemy
     tavily-python
     tiktoken
     unstructured
     uvicorn
+    webdriver-manager
   ];
 
+  preBuild = ''
+    cd frontend
+    npm install
+    npm run build
+    cd ..
+    mkdir -p gpt_researcher/static
+    cp -r frontend/dist/* gpt_researcher/static/
+  '';
+
   pythonImportsCheck = [
     "gpt_researcher"
   ];
