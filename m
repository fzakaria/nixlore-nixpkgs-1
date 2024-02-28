From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] nixops_unstable_*: Use explicit fixpoint with encapsulation
Date: Wed, 28 Feb 2024 14:27:26 +0000
Message-ID: <292099.patch.48150e79c52b@nixpkgs.nixlore.dev>
In-Reply-To: <292099@nixpkgs.nixlore.dev>
References: <292099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292099/commits/48150e79c52b4f212ddf608d85b242c0a957fc2b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in behavior. Just explicit recursion that's not taken
advantage of.

(This is working towards a managable setup for adding a bunch of
overriding methods that make life easier for external plugin
packagers.)
---
 .../networking/cluster/nixops/default.nix     | 119 ++++++++++--------
 1 file changed, 67 insertions(+), 52 deletions(-)

diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
index ea0f2af2b4fc..ad3caf0d9dbf 100644
--- a/pkgs/applications/networking/cluster/nixops/default.nix
+++ b/pkgs/applications/networking/cluster/nixops/default.nix
@@ -1,71 +1,86 @@
 { lib, python3 }:
 
 let
-  python = python3.override {
-    packageOverrides = self: super: {
-      nixops = self.callPackage ./unwrapped.nix { };
-    } // (plugins self);
-  };
+  inherit (lib) extends;
 
-  plugins = ps: with ps; rec {
-    nixops-aws = callPackage ./plugins/nixops-aws.nix { };
-    nixops-digitalocean = callPackage ./plugins/nixops-digitalocean.nix { };
-    nixops-encrypted-links = callPackage ./plugins/nixops-encrypted-links.nix { };
-    nixops-gce = callPackage ./plugins/nixops-gce.nix { };
-    nixops-hercules-ci = callPackage ./plugins/nixops-hercules-ci.nix { };
-    nixops-hetzner = callPackage ./plugins/nixops-hetzner.nix { };
-    nixops-hetznercloud = callPackage ./plugins/nixops-hetznercloud.nix { };
-    nixops-libvirtd = callPackage ./plugins/nixops-libvirtd.nix { };
-    nixops-vbox = callPackage ./plugins/nixops-vbox.nix { };
-    nixos-modules-contrib = callPackage ./plugins/nixos-modules-contrib.nix { };
+  # doc: https://github.com/NixOS/nixpkgs/pull/158781/files#diff-854251fa1fe071654921224671c8ba63c95feb2f96b2b3a9969c81676780053a
+  encapsulate = layerZero:
+    let
+      fixed = layerZero ({ extend = f: encapsulate (extends f layerZero); } // fixed);
+    in fixed.public;
 
-    # aliases for backwards compatibility
-    nixops-gcp = nixops-gce;
-    nixops-virtd = nixops-libvirtd;
-    nixopsvbox = nixops-vbox;
-  };
+  nixopsContextBase = this: {
 
-  withPlugins = withPlugins' { availablePlugins = plugins python.pkgs; };
+    python = python3.override {
+      packageOverrides = self: super: {
+        nixops = self.callPackage ./unwrapped.nix { };
+      } // (this.plugins self);
+    };
 
-  # selector is a function mapping pythonPackages to a list of plugins
-  # e.g. nixops_unstable.withPlugins (ps: with ps; [ nixops-aws ])
-  withPlugins' = { availablePlugins }: selector:
-    let
-      selectedPlugins = selector availablePlugins;
-      r = python.pkgs.toPythonApplication (python.pkgs.nixops.overridePythonAttrs (old: {
-        propagatedBuildInputs = old.propagatedBuildInputs ++ selectedPlugins;
+    plugins = ps: with ps; rec {
+      nixops-aws = callPackage ./plugins/nixops-aws.nix { };
+      nixops-digitalocean = callPackage ./plugins/nixops-digitalocean.nix { };
+      nixops-encrypted-links = callPackage ./plugins/nixops-encrypted-links.nix { };
+      nixops-gce = callPackage ./plugins/nixops-gce.nix { };
+      nixops-hercules-ci = callPackage ./plugins/nixops-hercules-ci.nix { };
+      nixops-hetzner = callPackage ./plugins/nixops-hetzner.nix { };
+      nixops-hetznercloud = callPackage ./plugins/nixops-hetznercloud.nix { };
+      nixops-libvirtd = callPackage ./plugins/nixops-libvirtd.nix { };
+      nixops-vbox = callPackage ./plugins/nixops-vbox.nix { };
+      nixos-modules-contrib = callPackage ./plugins/nixos-modules-contrib.nix { };
+
+      # aliases for backwards compatibility
+      nixops-gcp = nixops-gce;
+      nixops-virtd = nixops-libvirtd;
+      nixopsvbox = nixops-vbox;
+    };
 
-        # Propagating dependencies leaks them through $PYTHONPATH which causes issues
-        # when used in nix-shell.
-        postFixup = ''
-          rm $out/nix-support/propagated-build-inputs
-        '';
+    withPlugins = this.withPlugins' { availablePlugins = this.plugins this.python.pkgs; };
 
-        passthru = old.passthru // {
-          inherit availablePlugins selectedPlugins;
-          inherit withPlugins python;
-          tests = old.passthru.tests // {
-            nixos = old.passthru.tests.nixos.passthru.override {
-              nixopsPkg = r;
+    # selector is a function mapping pythonPackages to a list of plugins
+    # e.g. nixops_unstable.withPlugins (ps: with ps; [ nixops-aws ])
+    withPlugins' = { availablePlugins }: selector:
+      let
+        selectedPlugins = selector availablePlugins;
+        r = this.python.pkgs.toPythonApplication (this.python.pkgs.nixops.overridePythonAttrs (old: {
+          propagatedBuildInputs = old.propagatedBuildInputs ++ selectedPlugins;
+
+          # Propagating dependencies leaks them through $PYTHONPATH which causes issues
+          # when used in nix-shell.
+          postFixup = ''
+            rm $out/nix-support/propagated-build-inputs
+          '';
+
+          passthru = old.passthru // {
+            inherit availablePlugins selectedPlugins;
+            inherit (this) withPlugins python;
+            tests = old.passthru.tests // {
+              nixos = old.passthru.tests.nixos.passthru.override {
+                nixopsPkg = r;
+              };
+            }
+              # Make sure we also test with a configuration that's been extended with a plugin.
+              // lib.optionalAttrs (selectedPlugins == [ ]) {
+              withAPlugin =
+                lib.recurseIntoAttrs
+                  (this.withPlugins (ps: with ps; [ nixops-encrypted-links ])).tests;
             };
-          }
-            # Make sure we also test with a configuration that's been extended with a plugin.
-            // lib.optionalAttrs (selectedPlugins == [ ]) {
-            withAPlugin =
-              lib.recurseIntoAttrs
-                (withPlugins (ps: with ps; [ nixops-encrypted-links ])).tests;
           };
-        };
-      }));
-    in
-    r;
+        }));
+      in
+      r;
+
+    public = this.withPlugins (ps: []);
+  };
+
+  minimal = encapsulate nixopsContextBase;
 
 in
 {
-  nixops_unstable_minimal = withPlugins (ps: [ ]);
+  nixops_unstable_minimal = minimal;
 
   # Not recommended; too fragile.
-  nixops_unstable_full = withPlugins (ps: [
+  nixops_unstable_full = minimal.withPlugins (ps: [
     ps.nixops-aws
     ps.nixops-digitalocean
     ps.nixops-encrypted-links
