From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/55] llm: add enable-llm-cmd override
Date: Tue, 27 May 2025 16:27:01 +0000
Message-ID: <411459.patch.b8a7b821f7b0@nixpkgs.nixlore.dev>
In-Reply-To: <411459@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459/commits/b8a7b821f7b011381126ebc84a1abc834041263d
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llm/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/llm/package.nix b/pkgs/by-name/ll/llm/package.nix
index e6f75b05e21d..6b2e8d0ab4b4 100644
--- a/pkgs/by-name/ll/llm/package.nix
+++ b/pkgs/by-name/ll/llm/package.nix
@@ -2,16 +2,23 @@
   lib,
   python3Packages,
   enable-llm-anthropic ? false,
+  enable-llm-cmd ? false,
 }:
 
 let
-  inherit (python3Packages) toPythonApplication llm llm-anthropic;
+  inherit (python3Packages)
+    toPythonApplication
+    llm
+    llm-anthropic
+    llm-cmd
+    ;
 in
 
 toPythonApplication (
   llm.overrideAttrs (finalAttrs: {
     propagatedBuildInputs =
-      (finalAttrs.propagatedBuildInputs or [])
-      ++ lib.optionals enable-llm-anthropic [ llm-anthropic ];
+      (finalAttrs.propagatedBuildInputs or [ ])
+      ++ lib.optionals enable-llm-anthropic [ llm-anthropic ]
+      ++ lib.optionals enable-llm-cmd [ llm-cmd ];
   })
 )
