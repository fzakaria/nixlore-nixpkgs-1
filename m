From: "Rua" <ruawhitepaw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestion: Remove one nesting level
Date: Tue, 28 Jan 2025 17:13:11 +0000
Message-ID: <377595.patch.7a0016b1035e@nixpkgs.nixlore.dev>
In-Reply-To: <377595@nixpkgs.nixlore.dev>
References: <377595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377595/commits/7a0016b1035ee5df197cb71403c5942837169480
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nicoo <nicoo@mur.at>
---
 nixos/modules/programs/fish.nix | 56 ++++++++++++++++-----------------
 1 file changed, 27 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index 500f4546f7be..3132a5288eb6 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -381,35 +381,33 @@ in
       {
         etc = lib.mapAttrs' (name: def: {
           name = "fish/functions/${name}.fish";
-          value = {
-            source =
-              let
-                modifierStr = n: v: lib.optional (v != null) ''--${n}="${toString v}"'';
-                modifierStrs = n: v: lib.optional (v != null) "--${n}=${toString v}";
-                modifierBool = n: v: lib.optional (v != null && v) "--${n}";
-
-                mods =
-                  with def;
-                  modifierStr "description" description
-                  ++ modifierStr "wraps" wraps
-                  ++ modifierStr "on-event" onEvent
-                  ++ modifierStr "on-variable" onVariable
-                  ++ modifierStr "on-job-exit" onJobExit
-                  ++ modifierStr "on-process-exit" onProcessExit
-                  ++ modifierStr "on-signal" onSignal
-                  ++ modifierBool "no-scope-shadowing" noScopeShadowing
-                  ++ modifierStr "inherit-variable" inheritVariable
-                  ++ modifierStrs "argument-names" argumentNames;
-
-                modifiers = if lib.isAttrs def then " ${toString mods}" else "";
-                body = if lib.isAttrs def then def.body else def;
-              in
-              fishIndent "${name}.fish" ''
-                function ${name}${modifiers}
-                  ${lib.strings.removeSuffix "\n" body}
-                end
-              '';
-          };
+          value.source =
+            let
+              modifierStr = n: v: lib.optional (v != null) ''--${n}="${toString v}"'';
+              modifierStrs = n: v: lib.optional (v != null) "--${n}=${toString v}";
+              modifierBool = n: v: lib.optional (v != null && v) "--${n}";
+
+              mods =
+                with def;
+                modifierStr "description" description
+                ++ modifierStr "wraps" wraps
+                ++ modifierStr "on-event" onEvent
+                ++ modifierStr "on-variable" onVariable
+                ++ modifierStr "on-job-exit" onJobExit
+                ++ modifierStr "on-process-exit" onProcessExit
+                ++ modifierStr "on-signal" onSignal
+                ++ modifierBool "no-scope-shadowing" noScopeShadowing
+                ++ modifierStr "inherit-variable" inheritVariable
+                ++ modifierStrs "argument-names" argumentNames;
+
+              modifiers = if lib.isAttrs def then " ${toString mods}" else "";
+              body = if lib.isAttrs def then def.body else def;
+            in
+            fishIndent "${name}.fish" ''
+              function ${name}${modifiers}
+                ${lib.strings.removeSuffix "\n" body}
+              end
+            '';
         }) cfg.functions;
       }
 
