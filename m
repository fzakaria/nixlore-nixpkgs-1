From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/55] llm: add enable-llm-jq override
Date: Tue, 27 May 2025 16:27:04 +0000
Message-ID: <411459.patch.cf62949f3162@nixpkgs.nixlore.dev>
In-Reply-To: <411459@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459/commits/cf62949f31624f22dfa8ed76a8fc370358d3e0fb
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llm/package.nix                    | 5 ++++-
 pkgs/development/python-modules/llm-jq/default.nix | 5 ++---
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ll/llm/package.nix b/pkgs/by-name/ll/llm/package.nix
index b9d2b60e6370..0118f0764182 100644
--- a/pkgs/by-name/ll/llm/package.nix
+++ b/pkgs/by-name/ll/llm/package.nix
@@ -5,6 +5,7 @@
   enable-llm-cmd ? false,
   enable-llm-gemini ? false,
   enable-llm-gguf ? false,
+  enable-llm-jq ? false,
 }:
 
 let
@@ -15,6 +16,7 @@ let
     llm-cmd
     llm-gemini
     llm-gguf
+    llm-jq
     ;
 in
 
@@ -25,6 +27,7 @@ toPythonApplication (
       ++ lib.optionals enable-llm-anthropic [ llm-anthropic ]
       ++ lib.optionals enable-llm-cmd [ llm-cmd ]
       ++ lib.optionals enable-llm-gemini [ llm-gemini ]
-      ++ lib.optionals enable-llm-gguf [ llm-gguf ];
+      ++ lib.optionals enable-llm-gguf [ llm-gguf ]
+      ++ lib.optionals enable-llm-jq [ llm-jq ];
   })
 )
diff --git a/pkgs/development/python-modules/llm-jq/default.nix b/pkgs/development/python-modules/llm-jq/default.nix
index 14ab4046712e..dab2b6727c9e 100644
--- a/pkgs/development/python-modules/llm-jq/default.nix
+++ b/pkgs/development/python-modules/llm-jq/default.nix
@@ -21,12 +21,11 @@ buildPythonPackage rec {
 
   build-system = [
     setuptools
-  ];
-
-  dependencies = [
     llm
   ];
 
+  dependencies = [ ];
+
   pythonImportsCheck = [ "llm_jq" ];
 
   passthru.tests = {
