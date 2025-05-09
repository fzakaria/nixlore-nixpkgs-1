From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Revert "nixos/lib/testing: avoid generating darwin VM tests"
Date: Fri, 09 May 2025 14:19:56 +0000
Message-ID: <405599.patch.18e2327aa788@nixpkgs.nixlore.dev>
In-Reply-To: <405599@nixpkgs.nixlore.dev>
References: <405599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405599/commits/18e2327aa788d7885d65769ec5b566fdbe434f73
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 72155225aa62c6ac9bc67a1253079f140045511f.
---
 nixos/lib/testing/default.nix | 16 +++++++---------
 nixos/lib/testing/meta.nix    |  4 +---
 2 files changed, 8 insertions(+), 12 deletions(-)

diff --git a/nixos/lib/testing/default.nix b/nixos/lib/testing/default.nix
index 7d511619e32d..7fdd454c22b8 100644
--- a/nixos/lib/testing/default.nix
+++ b/nixos/lib/testing/default.nix
@@ -9,15 +9,13 @@ let
     };
   runTest =
     module:
-    # Infra issue: virtualization on darwin doesn't seem to work yet.
-    lib.addMetaAttrs { hydraPlatforms = lib.platforms.linux; }
-      (evalTest (
-        { config, ... }:
-        {
-          imports = [ module ];
-          result = config.test;
-        }
-      )).config.result;
+    (evalTest (
+      { config, ... }:
+      {
+        imports = [ module ];
+        result = config.test;
+      }
+    )).config.result;
 
   testModules = [
     ./call-test.nix
diff --git a/nixos/lib/testing/meta.nix b/nixos/lib/testing/meta.nix
index 6c6cfc49f141..0a4c89ed4b06 100644
--- a/nixos/lib/testing/meta.nix
+++ b/nixos/lib/testing/meta.nix
@@ -36,9 +36,7 @@ in
           };
           platforms = lib.mkOption {
             type = types.listOf types.raw;
-            # darwin could be added, but it would add VM tests that don't work on Hydra.nixos.org (so far)
-            # see https://github.com/NixOS/nixpkgs/pull/303597#issuecomment-2128782362
-            default = lib.platforms.linux;
+            default = lib.platforms.linux ++ lib.platforms.darwin;
             description = ''
               Sets the [`meta.platforms`](https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms) attribute on the [{option}`test`](#test-opt-test) derivation.
             '';
