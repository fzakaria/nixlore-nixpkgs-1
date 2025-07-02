From: "Timon Schelling" <me@timon.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.*: replace version checks
Date: Wed, 02 Jul 2025 16:42:40 +0000
Message-ID: <421842.patch.f5ce1684fa81@nixpkgs.nixlore.dev>
In-Reply-To: <421842@nixpkgs.nixlore.dev>
References: <421842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421842/commits/f5ce1684fa8146295e690c2264061902719d7190
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `versionCheckHook` plugins are not allowed to have a `-unstable` suffix unless the executable also reports it in that way.

`versionCheck` allows plugin version to have a `-unstable` suffix without expecting the plugin to report it that way.
---
 pkgs/shells/nushell/plugins/default.nix | 46 +++++++++++++------------
 1 file changed, 24 insertions(+), 22 deletions(-)

diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
index df15b6aadd15..365ab2c5e337 100644
--- a/pkgs/shells/nushell/plugins/default.nix
+++ b/pkgs/shells/nushell/plugins/default.nix
@@ -2,10 +2,10 @@
   lib,
   config,
   newScope,
-  dbus,
-  versionCheckHook,
-  nushell,
   runCommand,
+  nushell,
+  testers,
+  dbus,
 }:
 
 lib.makeScope newScope (
@@ -13,34 +13,36 @@ lib.makeScope newScope (
 
   lib.mapAttrs
     (
-      _n: p:
-      let
-        # add two checks:
-        # - `versionCheckhook`, checks wether it's a binary that is able to
-        #   display its own version
-        # - A check which loads the plugin into the current version of nushell,
-        #   to detect incompatibilities (plugins are compiled for very specific
-        #   versions of nushell). If this fails, either update the plugin or mark
-        #   as broken.
-        withChecks = p.overrideAttrs (
-          final: _prev: {
-            doInstallCheck = true;
-            nativeInstallCheckInputs = [ versionCheckHook ];
+      _n: package:
 
-            passthru.tests.loadCheck =
+      # add two checks:
+      # - A check which loads the plugin into the current version of nushell,
+      #   to detect incompatibilities (plugins are compiled for very specific
+      #   versions of nushell). If this fails, either update the plugin or mark
+      #   as broken.
+      # - `versionCheck`, checks wether it's a binary that is able to
+      #   display its own version. Suffix `-unstable-*` is ignored.
+      package.overrideAttrs (
+        final: _prev: {
+          passthru.tests = {
+            loadCheck =
               let
                 nu = lib.getExe nushell;
-                plugin = lib.getExe withChecks;
+                plugin = lib.getExe package;
               in
               runCommand "test-load-${final.pname}" { } ''
                 touch $out
                 ${nu} -n -c "plugin add --plugin-config $out ${plugin}"
                 ${nu} -n -c "plugin use --plugin-config $out ${plugin}"
               '';
-          }
-        );
-      in
-      withChecks
+            versionCheck = testers.testVersion {
+              inherit package;
+              command = "${lib.getExe package} --help";
+              version = lib.head (lib.splitString "-unstable" final.version);
+            };
+          };
+        }
+      )
     )
     (
       with self;
