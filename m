From: "Chun Yu" <lamchunyu00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.aider-chat: add additional dependencies for help
Date: Wed, 26 Mar 2025 09:11:13 +0000
Message-ID: <393339.patch.7cce75a6f3ba@nixpkgs.nixlore.dev>
In-Reply-To: <393339@nixpkgs.nixlore.dev>
References: <393339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393339/commits/7cce75a6f3ba79802a2189e33ee2fe33e27094dd
X-GitHub-Login: gunbux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aider-chat/default.nix     | 37 ++++++++++++++++---
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
index 7fc8ac807754..08771cbb23e4 100644
--- a/pkgs/development/python-modules/aider-chat/default.nix
+++ b/pkgs/development/python-modules/aider-chat/default.nix
@@ -6,9 +6,18 @@
   gitMinimal,
   portaudio,
   playwright-driver,
+  symlinkJoin,
+  nltk-data,
 }:
 
 let
+  aider-nltk-data = symlinkJoin {
+    name = "aider-nltk-data";
+    paths = [
+      nltk-data.punkt_tab
+      nltk-data.stopwords
+    ];
+  };
   python3 = python312.override {
     self = python3;
     packageOverrides = _: super: { tree-sitter = super.tree-sitter_0_21; };
@@ -161,8 +170,12 @@ let
       ];
 
     makeWrapperArgs = [
-      "--set AIDER_CHECK_UPDATE false"
-      "--set AIDER_ANALYTICS false"
+      "--set"
+      "AIDER_CHECK_UPDATE"
+      "false"
+      "--set"
+      "AIDER_ANALYTICS"
+      "false"
     ];
 
     preCheck = ''
@@ -184,6 +197,7 @@ let
         llama-index-core
         llama-index-embeddings-huggingface
         torch
+        nltk
       ];
       bedrock = [
         boto3
@@ -218,8 +232,21 @@ let
             playwrightArgs =
               if withPlaywright || withAll then
                 [
-                  "--set PLAYWRIGHT_BROWSERS_PATH ${playwright-driver.browsers}"
-                  "--set PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS=true"
+                  "--set"
+                  "PLAYWRIGHT_BROWSERS_PATH"
+                  "${playwright-driver.browsers}"
+                  "--set"
+                  "PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS"
+                  "true"
+                ]
+              else
+                [ ];
+            helpArgs =
+              if withHelp || withAll then
+                [
+                  "--set"
+                  "NLTK_DATA"
+                  "${aider-nltk-data}"
                 ]
               else
                 [ ];
@@ -227,7 +254,7 @@ let
           {
             dependencies = dependencies ++ playwrightDeps ++ browserDeps ++ helpDeps ++ bedrockDeps;
             propagatedBuildInputs = propagatedBuildInputs ++ playwrightInputs;
-            makeWrapperArgs = makeWrapperArgs ++ playwrightArgs;
+            makeWrapperArgs = makeWrapperArgs ++ playwrightArgs ++ helpArgs;
           }
         );
     };
