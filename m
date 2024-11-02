From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aider-chat: 0.60.0 -> 0.61.0
Date: Sat, 02 Nov 2024 10:37:20 +0000
Message-ID: <353083.patch.2432363385b9@nixpkgs.nixlore.dev>
In-Reply-To: <353083@nixpkgs.nixlore.dev>
References: <353083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353083/commits/2432363385b9e705ab2b48dc905b065881f29da2
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aider-chat/package.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index 2b2e9cc9dbbe..400cce650f94 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -12,7 +12,7 @@ let
     self = python3;
     packageOverrides = _: super: { tree-sitter = super.tree-sitter_0_21; };
   };
-  version = "0.60.0";
+  version = "0.61.0";
 in
 python3.pkgs.buildPythonApplication {
   pname = "aider-chat";
@@ -23,7 +23,7 @@ python3.pkgs.buildPythonApplication {
     owner = "Aider-AI";
     repo = "aider";
     rev = "refs/tags/v${version}";
-    hash = "sha256-0jAdUcGGJzxvTKY/56an0oLEghZHz6fdNLg8cPer1Qc=";
+    hash = "sha256-C1VMdLRb+FVN8zwWRa7RCkRxZgdUPNUfBdAjMi9efjQ=";
   };
 
   pythonRelaxDeps = true;
@@ -113,6 +113,13 @@ python3.pkgs.buildPythonApplication {
     wcwidth
     yarl
     zipp
+
+    # Not listed in requirements
+    mixpanel
+    monotonic
+    posthog
+    propcache
+    python-dateutil
   ];
 
   buildInputs = [ portaudio ];
@@ -151,6 +158,15 @@ python3.pkgs.buildPythonApplication {
     export AIDER_CHECK_UPDATE=false
   '';
 
+  optional-dependencies = with python3.pkgs; {
+    playwright = [
+      greenlet
+      playwright
+      pyee
+      typing-extensions
+    ];
+  };
+
   meta = {
     description = "AI pair programming in your terminal";
     homepage = "https://github.com/paul-gauthier/aider";
