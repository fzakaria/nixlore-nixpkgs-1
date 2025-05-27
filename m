From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/55] llm: add enable-llm-ollama override
Date: Tue, 27 May 2025 16:27:05 +0000
Message-ID: <411459.patch.96bde7a7d37a@nixpkgs.nixlore.dev>
In-Reply-To: <411459@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459/commits/96bde7a7d37aa6809ad20c7a1378ea02901b95ff
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llm/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ll/llm/package.nix b/pkgs/by-name/ll/llm/package.nix
index 0118f0764182..1da85212037c 100644
--- a/pkgs/by-name/ll/llm/package.nix
+++ b/pkgs/by-name/ll/llm/package.nix
@@ -6,6 +6,7 @@
   enable-llm-gemini ? false,
   enable-llm-gguf ? false,
   enable-llm-jq ? false,
+  enable-llm-ollama ? false,
 }:
 
 let
@@ -17,6 +18,7 @@ let
     llm-gemini
     llm-gguf
     llm-jq
+    llm-ollama
     ;
 in
 
@@ -28,6 +30,7 @@ toPythonApplication (
       ++ lib.optionals enable-llm-cmd [ llm-cmd ]
       ++ lib.optionals enable-llm-gemini [ llm-gemini ]
       ++ lib.optionals enable-llm-gguf [ llm-gguf ]
-      ++ lib.optionals enable-llm-jq [ llm-jq ];
+      ++ lib.optionals enable-llm-jq [ llm-jq ]
+      ++ lib.optionals enable-llm-ollama [ llm-ollama ];
   })
 )
