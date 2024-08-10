From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] khoj: 1.30.7 -> 1.34.0
Date: Sat, 10 Aug 2024 12:10:42 +0000
Message-ID: <333664.patch.ed5e6f3b29f4@nixpkgs.nixlore.dev>
In-Reply-To: <333664@nixpkgs.nixlore.dev>
References: <333664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333664/commits/ed5e6f3b29f4e4683b785f21ad5b0e7c94562975
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kh/khoj/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kh/khoj/package.nix b/pkgs/by-name/kh/khoj/package.nix
index 4ccf8ca95673..f9f042cfcff7 100644
--- a/pkgs/by-name/kh/khoj/package.nix
+++ b/pkgs/by-name/kh/khoj/package.nix
@@ -13,14 +13,14 @@ let
 in
 python3.pkgs.buildPythonApplication rec {
   pname = "khoj";
-  version = "1.30.7";
+  version = "1.34.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "debanjum";
     repo = "khoj";
     rev = "refs/tags/${version}";
-    hash = "sha256-upZqXNlDhTk/aXrLtnvdOJdrE58CnbdqUZdiaqM3xao=";
+    hash = "sha256-2phYdEkhqRVFlYAeJLH1UlbaqP3Q1V0OM06BDUqbGa0=";
   };
 
   env = {
@@ -68,13 +68,13 @@ python3.pkgs.buildPythonApplication rec {
       uvicorn
       aiohttp
       langchain
-      langchain-openai
       langchain-community
       requests
       # Tenacity is duplicated in the upstream pyproject.toml file
       anyio
       pymupdf
       django_5
+      # django-unfold
       authlib
       # llama-cpp-python # not yet packaged
       itsdangerous
@@ -99,6 +99,9 @@ python3.pkgs.buildPythonApplication rec {
       anthropic
       docx2txt
       google-generativeai
+      pyjson5
+      resend
+      email-validator
     ]
     ++ python3.pkgs.pydantic.optional-dependencies.email;
 
