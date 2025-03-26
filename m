From: "Chun Yu" <lamchunyu00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.aider-chat: add bedrock optional dependencies
Date: Wed, 26 Mar 2025 09:11:12 +0000
Message-ID: <393339.patch.b54f01f1c069@nixpkgs.nixlore.dev>
In-Reply-To: <393339@nixpkgs.nixlore.dev>
References: <393339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393339/commits/b54f01f1c069ad8f070e552ca00778c0a1a99aff
X-GitHub-Login: gunbux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aider-chat/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
index d02baf5434dc..7fc8ac807754 100644
--- a/pkgs/development/python-modules/aider-chat/default.nix
+++ b/pkgs/development/python-modules/aider-chat/default.nix
@@ -185,6 +185,9 @@ let
         llama-index-embeddings-huggingface
         torch
       ];
+      bedrock = [
+        boto3
+      ];
     };
 
     passthru = {
@@ -193,6 +196,7 @@ let
           withPlaywright ? false,
           withBrowser ? false,
           withHelp ? false,
+          withBedrock ? false,
           withAll ? false,
           ...
         }:
@@ -208,6 +212,7 @@ let
               if withPlaywright || withAll then aider-chat.optional-dependencies.playwright else [ ];
             browserDeps = if withBrowser || withAll then aider-chat.optional-dependencies.browser else [ ];
             helpDeps = if withHelp || withAll then aider-chat.optional-dependencies.help else [ ];
+            bedrockDeps = if withBedrock || withAll then aider-chat.optional-dependencies.bedrock else [ ];
 
             playwrightInputs = if withPlaywright || withAll then [ playwright-driver.browsers ] else [ ];
             playwrightArgs =
@@ -220,7 +225,7 @@ let
                 [ ];
           in
           {
-            dependencies = dependencies ++ playwrightDeps ++ browserDeps ++ helpDeps;
+            dependencies = dependencies ++ playwrightDeps ++ browserDeps ++ helpDeps ++ bedrockDeps;
             propagatedBuildInputs = propagatedBuildInputs ++ playwrightInputs;
             makeWrapperArgs = makeWrapperArgs ++ playwrightArgs;
           }
