From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lib/tests/systems.nix: simplify `test_equals_unequal` using removeAttrs
Date: Fri, 07 Feb 2025 06:04:27 +0000
Message-ID: <380005.patch.d4b968ff0be4@nixpkgs.nixlore.dev>
In-Reply-To: <380005@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005/commits/d4b968ff0be4c6f4817ed627bf54ae5ab1b284f1
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A `removeAttrs` call was added by 4eca30db7da1aca7b7e91793d54a72739b8a407c
We may as well use it to simplify the test's implementation.
---
 lib/tests/systems.nix | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index 0bc62e9f478b..8e593dc197fd 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -267,18 +267,7 @@ lib.runTests (
           in
           {
             expr = lib.systems.equals (lib.systems.elaborate "x86_64-linux") modified;
-            expected =
-              {
-                # Changes in these attrs are not detectable because they're function.
-                # The functions should be derived from the data, so this is not a problem.
-                canExecute = null;
-                emulator = null;
-                emulatorAvailable = null;
-                equals = null;
-                notEquals = null;
-                staticEmulatorAvailable = null;
-                isCompatible = null;
-              } ? ${platformAttrName};
+            expected = false;
           };
       })
       # x86_64-linux is an arbitrary choice, just to get all the elaborated attrNames
@@ -286,6 +275,15 @@ lib.runTests (
         builtins.removeAttrs (lib.systems.elaborate "x86_64-linux") [
           # Avoid the warning
           "warnAboutPlatformEquals"
+          # Changes in these attrs are not detectable because they're function.
+          # The functions should be derived from the data, so this is not a problem.
+          "canExecute"
+          "emulator"
+          "emulatorAvailable"
+          "equals"
+          "isCompatible"
+          "notEquals"
+          "staticEmulatorAvailable"
         ]
       )
 
