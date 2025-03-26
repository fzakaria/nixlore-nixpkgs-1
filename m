From: "Chun Yu" <lamchunyu00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.aider-chat: add optional dependencies
Date: Wed, 26 Mar 2025 09:11:10 +0000
Message-ID: <393339.patch.fca131252727@nixpkgs.nixlore.dev>
In-Reply-To: <393339@nixpkgs.nixlore.dev>
References: <393339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393339/commits/fca131252727c44b34f6b171e718f1b357dda05c
X-GitHub-Login: gunbux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aider-chat/default.nix     | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
index 76f8e414febb..d4879ed33c9f 100644
--- a/pkgs/development/python-modules/aider-chat/default.nix
+++ b/pkgs/development/python-modules/aider-chat/default.nix
@@ -177,6 +177,14 @@ let
         pyee
         typing-extensions
       ];
+      browser = [
+        streamlit
+      ];
+      help = [
+        llama-index-core
+        llama-index-embeddings-huggingface
+        torch
+      ];
     };
 
     passthru = {
@@ -196,6 +204,41 @@ let
           ];
         }
       );
+
+      withBrowser = aider-chat.overridePythonAttrs (
+        { dependencies, ... }:
+        {
+          dependencies = dependencies ++ aider-chat.optional-dependencies.browser;
+        }
+      );
+
+      withHelp = aider-chat.overridePythonAttrs (
+        { dependencies, ... }:
+        {
+          dependencies = dependencies ++ aider-chat.optional-dependencies.help;
+        }
+      );
+
+      withOptional = aider-chat.overridePythonAttrs (
+        {
+          dependencies,
+          makeWrapperArgs,
+          propagatedBuildInputs ? [ ],
+          ...
+        }:
+        {
+          dependencies =
+            dependencies
+            ++ aider-chat.optional-dependencies.playwright
+            ++ aider-chat.optional-dependencies.browser
+            ++ aider-chat.optional-dependencies.help;
+          propagatedBuildInputs = propagatedBuildInputs ++ [ playwright-driver.browsers ];
+          makeWrapperArgs = makeWrapperArgs ++ [
+            "--set PLAYWRIGHT_BROWSERS_PATH ${playwright-driver.browsers}"
+            "--set PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS=true"
+          ];
+        }
+      );
     };
 
     meta = {
