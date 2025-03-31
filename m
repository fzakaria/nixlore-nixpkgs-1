From: "alastairdb" <alastairdb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aider-chat: add optional dependencies for help and browser support
Date: Mon, 31 Mar 2025 15:40:26 +0000
Message-ID: <393339.c2766630103@nixpkgs.nixlore.dev>
In-Reply-To: <393339@nixpkgs.nixlore.dev>
References: <393339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393339#issuecomment-2766630103
X-GitHub-Login: alastairdb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm could you share how you got it to work?

Diff against the version in 24.11:

``` diff
*** nixpkgs/pkgs/by-name/ai/aider-chat/package.nix	Mon Mar 31 17:30:45 2025
--- pkgs/aider-chat-full/default.nix	Mon Mar 31 12:48:10 2025
***************
*** 5,13 ****
--- 5,22 ----
    fetchFromGitHub,
    gitMinimal,
    portaudio,
+   symlinkJoin,
+   nltk-data,
  }:
  
  let
+   aider-nltk-data = symlinkJoin {
+     name = "aider-nltk-data";
+     paths = [
+       nltk-data.punkt_tab
+       nltk-data.stopwords
+     ];
+   };
    python3 = python311.override {
      self = python3;
      packageOverrides = _: super: { tree-sitter = super.tree-sitter_0_21; };
***************
*** 164,169 ****
--- 173,184 ----
          pyee
          typing-extensions
        ];
+       help = [
+         llama-index-core
+         llama-index-embeddings-huggingface
+         torch
+         nltk
+       ];
      };
  
      passthru = {
***************
*** 173,178 ****
--- 188,203 ----
            dependencies = dependencies ++ aider-chat.optional-dependencies.playwright;
          }
        );
+       withHelp = aider-chat.overridePythonAttrs (
+         { dependencies, ... }:
+         {
+           dependencies = dependencies ++ aider-chat.optional-dependencies.help;
+           makeWrapperArgs = [
+             "--set NLTK_DATA ${aider-nltk-data}"
+           ];
+         }
+       );
+ 
      };
  
      meta = {
```
