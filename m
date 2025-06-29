From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wyoming/faster-whisper: fix eval
Date: Sun, 29 Jun 2025 20:15:57 +0000
Message-ID: <421107.patch.59f235c79d38@nixpkgs.nixlore.dev>
In-Reply-To: <421107@nixpkgs.nixlore.dev>
References: <421107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421107/commits/59f235c79d3844a5c8baa9b1c9eacfc934561283
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Various issues were introduced in the latest update that required module
changes. This can be attributed to an apparent lack of attention for
which I apologize.
---
 .../wyoming/faster-whisper.nix                | 26 +++++++++----------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
index 7c52cafac33a..26f7955d9b08 100644
--- a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
+++ b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
@@ -25,14 +25,6 @@ let
   inherit (utils)
     escapeSystemdExecArgs
     ;
-
-  finalPackage = cfg.package.overridePythonAttrs (oldAttrs: {
-    dependencies =
-      oldAttrs.dependencies
-      # for transformer model support
-      ++ optionals cfg.useTransformers oldAttrs.optional-dependencies.transformers;
-  });
-
 in
 
 {
@@ -280,15 +272,21 @@ in
         ;
     in
     mkIf (cfg.servers != { }) {
-      assertions = mapAttrsToList (
-        server: options: {
-          assertion = options.useTransformers -> options.initialPrompt == null;
-          message = "wyoming-faster-whisper/${server}: Transformer models (`useTransformers`) do not currently support an `initialPrompt`.";
-        }
-      );
+      assertions = mapAttrsToList (server: options: {
+        assertion = options.useTransformers -> options.initialPrompt == null;
+        message = "wyoming-faster-whisper/${server}: Transformer models (`useTransformers`) do not currently support an `initialPrompt`.";
+      }) cfg.servers;
 
       systemd.services = mapAttrs' (
         server: options:
+        let
+          finalPackage = cfg.package.overridePythonAttrs (oldAttrs: {
+            dependencies =
+              oldAttrs.dependencies
+              # for transformer model support
+              ++ optionals options.useTransformers oldAttrs.optional-dependencies.transformers;
+          });
+        in
         nameValuePair "wyoming-faster-whisper-${server}" {
           inherit (options) enable;
           description = "Wyoming faster-whisper server instance ${server}";
