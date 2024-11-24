From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aider-chat: 0.62.0 -> 0.65.0
Date: Sun, 24 Nov 2024 22:31:50 +0000
Message-ID: <358832.patch.47e05fadce42@nixpkgs.nixlore.dev>
In-Reply-To: <358832@nixpkgs.nixlore.dev>
References: <358832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358832/commits/47e05fadce428f2f8a7de7ad086d36d710712a66
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aider-chat/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index ab55239d814e..021cad249bb0 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -12,7 +12,7 @@ let
     self = python3;
     packageOverrides = _: super: { tree-sitter = super.tree-sitter_0_21; };
   };
-  version = "0.62.0";
+  version = "0.65.0";
   aider-chat = python3.pkgs.buildPythonApplication {
     pname = "aider-chat";
     inherit version;
@@ -22,7 +22,7 @@ let
       owner = "Aider-AI";
       repo = "aider";
       rev = "refs/tags/v${version}";
-      hash = "sha256-o5vyOaJSUcdwuHBbzgpo5RDpZLnIur5dM+b7Y7PVBXA=";
+      hash = "sha256-crQnkTOujflBcAAOY8rjgSEioM/9Vxud3UfgipJ07uA=";
     };
 
     pythonRelaxDeps = true;
@@ -150,11 +150,16 @@ let
         # Tests fails on darwin
         "test_dark_mode_sets_code_theme"
         "test_default_env_file_sets_automatic_variable"
+        # FileNotFoundError: [Errno 2] No such file or directory: 'vim'
+        "test_pipe_editor"
       ];
 
+    makeWrapperArgs = [
+      "--set AIDER_CHECK_UPDATE false"
+    ];
+
     preCheck = ''
       export HOME=$(mktemp -d)
-      export AIDER_CHECK_UPDATE=false
     '';
 
     optional-dependencies = with python3.pkgs; {
