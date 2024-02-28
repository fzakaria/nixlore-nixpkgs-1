From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] nixops_unstable_*: Remove unnecessary r fixpoint
Date: Wed, 28 Feb 2024 14:27:29 +0000
Message-ID: <292099.patch.88e807a141d2@nixpkgs.nixlore.dev>
In-Reply-To: <292099@nixpkgs.nixlore.dev>
References: <292099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292099/commits/88e807a141d2d5e9049083381ec2a9ac9148455a
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/nixops/default.nix     | 50 +++++++++----------
 1 file changed, 23 insertions(+), 27 deletions(-)

diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
index 8bcd0f9db630..4d61e019a33e 100644
--- a/pkgs/applications/networking/cluster/nixops/default.nix
+++ b/pkgs/applications/networking/cluster/nixops/default.nix
@@ -46,34 +46,30 @@ let
         selectedPlugins = selector this.availablePlugins;
       });
 
-    rawPackage =
-      let
-        r = this.python.pkgs.toPythonApplication (this.python.pkgs.nixops.overridePythonAttrs (old: {
-          propagatedBuildInputs = old.propagatedBuildInputs ++ this.selectedPlugins;
-
-          # Propagating dependencies leaks them through $PYTHONPATH which causes issues
-          # when used in nix-shell.
-          postFixup = ''
-            rm $out/nix-support/propagated-build-inputs
-          '';
-
-          passthru = old.passthru // {
-            inherit (this) selectedPlugins availablePlugins withPlugins python;
-            tests = old.passthru.tests // {
-              nixos = old.passthru.tests.nixos.passthru.override {
-                nixopsPkg = r;
-              };
-            }
-              # Make sure we also test with a configuration that's been extended with a plugin.
-              // lib.optionalAttrs (this.selectedPlugins == [ ]) {
-              withAPlugin =
-                lib.recurseIntoAttrs
-                  (this.withPlugins (ps: with ps; [ nixops-encrypted-links ])).tests;
-            };
+    rawPackage = this.python.pkgs.toPythonApplication (this.python.pkgs.nixops.overridePythonAttrs (old: {
+      propagatedBuildInputs = old.propagatedBuildInputs ++ this.selectedPlugins;
+
+      # Propagating dependencies leaks them through $PYTHONPATH which causes issues
+      # when used in nix-shell.
+      postFixup = ''
+        rm $out/nix-support/propagated-build-inputs
+      '';
+
+      passthru = old.passthru // {
+        inherit (this) selectedPlugins availablePlugins withPlugins python;
+        tests = old.passthru.tests // {
+          nixos = old.passthru.tests.nixos.passthru.override {
+            nixopsPkg = rawPackage;
           };
-        }));
-      in
-      r;
+        }
+          # Make sure we also test with a configuration that's been extended with a plugin.
+          // lib.optionalAttrs (this.selectedPlugins == [ ]) {
+          withAPlugin =
+            lib.recurseIntoAttrs
+              (this.withPlugins (ps: with ps; [ nixops-encrypted-links ])).tests;
+        };
+      };
+    }));
 
     public = this.rawPackage;
   };
