From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/55] llm: add enable-llm-openai-plugin override
Date: Tue, 27 May 2025 16:27:06 +0000
Message-ID: <411459.patch.c48e583dd99b@nixpkgs.nixlore.dev>
In-Reply-To: <411459@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459/commits/c48e583dd99b50446138ff72f8cbed7e8903a966
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llm/package.nix                              | 5 ++++-
 .../development/python-modules/llm-openai-plugin/default.nix | 2 +-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ll/llm/package.nix b/pkgs/by-name/ll/llm/package.nix
index 1da85212037c..f3d5fce75228 100644
--- a/pkgs/by-name/ll/llm/package.nix
+++ b/pkgs/by-name/ll/llm/package.nix
@@ -7,6 +7,7 @@
   enable-llm-gguf ? false,
   enable-llm-jq ? false,
   enable-llm-ollama ? false,
+  enable-llm-openai-plugin ? false,
 }:
 
 let
@@ -19,6 +20,7 @@ let
     llm-gguf
     llm-jq
     llm-ollama
+    llm-openai-plugin
     ;
 in
 
@@ -31,6 +33,7 @@ toPythonApplication (
       ++ lib.optionals enable-llm-gemini [ llm-gemini ]
       ++ lib.optionals enable-llm-gguf [ llm-gguf ]
       ++ lib.optionals enable-llm-jq [ llm-jq ]
-      ++ lib.optionals enable-llm-ollama [ llm-ollama ];
+      ++ lib.optionals enable-llm-ollama [ llm-ollama ]
+      ++ lib.optionals enable-llm-openai-plugin [ llm-openai-plugin ];
   })
 )
diff --git a/pkgs/development/python-modules/llm-openai-plugin/default.nix b/pkgs/development/python-modules/llm-openai-plugin/default.nix
index 76f13696a877..d978142bd1c7 100644
--- a/pkgs/development/python-modules/llm-openai-plugin/default.nix
+++ b/pkgs/development/python-modules/llm-openai-plugin/default.nix
@@ -27,10 +27,10 @@ buildPythonPackage rec {
 
   build-system = [
     setuptools
+    llm
   ];
 
   dependencies = [
-    llm
     openai
   ];
 
