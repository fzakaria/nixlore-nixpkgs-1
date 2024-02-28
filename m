From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] pkgs/applications/networking/cluster/nixops/default.nix: Format
Date: Wed, 28 Feb 2024 14:27:25 +0000
Message-ID: <292099.patch.27b08a25ccef@nixpkgs.nixlore.dev>
In-Reply-To: <292099@nixpkgs.nixlore.dev>
References: <292099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292099/commits/27b08a25ccef11709250163a5121ea3607115b2c
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/nixops/default.nix     | 57 ++++++++++---------
 1 file changed, 30 insertions(+), 27 deletions(-)

diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
index e6a8a69cc4c7..ea0f2af2b4fc 100644
--- a/pkgs/applications/networking/cluster/nixops/default.nix
+++ b/pkgs/applications/networking/cluster/nixops/default.nix
@@ -29,37 +29,40 @@ let
 
   # selector is a function mapping pythonPackages to a list of plugins
   # e.g. nixops_unstable.withPlugins (ps: with ps; [ nixops-aws ])
-  withPlugins' = { availablePlugins }: selector: let
-   selectedPlugins = selector availablePlugins;
-   r = python.pkgs.toPythonApplication (python.pkgs.nixops.overridePythonAttrs (old: {
-    propagatedBuildInputs = old.propagatedBuildInputs ++ selectedPlugins;
+  withPlugins' = { availablePlugins }: selector:
+    let
+      selectedPlugins = selector availablePlugins;
+      r = python.pkgs.toPythonApplication (python.pkgs.nixops.overridePythonAttrs (old: {
+        propagatedBuildInputs = old.propagatedBuildInputs ++ selectedPlugins;
 
-    # Propagating dependencies leaks them through $PYTHONPATH which causes issues
-    # when used in nix-shell.
-    postFixup = ''
-      rm $out/nix-support/propagated-build-inputs
-    '';
+        # Propagating dependencies leaks them through $PYTHONPATH which causes issues
+        # when used in nix-shell.
+        postFixup = ''
+          rm $out/nix-support/propagated-build-inputs
+        '';
 
-    passthru = old.passthru // {
-      inherit availablePlugins selectedPlugins;
-      inherit withPlugins python;
-      tests = old.passthru.tests // {
-        nixos = old.passthru.tests.nixos.passthru.override {
-          nixopsPkg = r;
+        passthru = old.passthru // {
+          inherit availablePlugins selectedPlugins;
+          inherit withPlugins python;
+          tests = old.passthru.tests // {
+            nixos = old.passthru.tests.nixos.passthru.override {
+              nixopsPkg = r;
+            };
+          }
+            # Make sure we also test with a configuration that's been extended with a plugin.
+            // lib.optionalAttrs (selectedPlugins == [ ]) {
+            withAPlugin =
+              lib.recurseIntoAttrs
+                (withPlugins (ps: with ps; [ nixops-encrypted-links ])).tests;
+          };
         };
-      }
-      # Make sure we also test with a configuration that's been extended with a plugin.
-      // lib.optionalAttrs (selectedPlugins == []) {
-        withAPlugin =
-          lib.recurseIntoAttrs
-            (withPlugins (ps: with ps; [ nixops-encrypted-links ])).tests;
-      };
-    };
-  }));
-  in r;
+      }));
+    in
+    r;
 
-in {
-  nixops_unstable_minimal = withPlugins (ps: []);
+in
+{
+  nixops_unstable_minimal = withPlugins (ps: [ ]);
 
   # Not recommended; too fragile.
   nixops_unstable_full = withPlugins (ps: [
