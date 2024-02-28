From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] nixops_unstable_*: Add addAvailablePlugins
Date: Wed, 28 Feb 2024 14:27:31 +0000
Message-ID: <292099.patch.5a1285c21631@nixpkgs.nixlore.dev>
In-Reply-To: <292099@nixpkgs.nixlore.dev>
References: <292099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292099/commits/5a1285c2163173217d2adc5f56a4b7bd5234b714
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/nixops/default.nix        | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
index 058400c2d94d..d3efd3ed2448 100644
--- a/pkgs/applications/networking/cluster/nixops/default.nix
+++ b/pkgs/applications/networking/cluster/nixops/default.nix
@@ -14,10 +14,10 @@ let
     python = python3.override {
       packageOverrides = self: super: {
         nixops = self.callPackage ./unwrapped.nix { };
-      } // (this.plugins self);
+      } // (this.plugins self super);
     };
 
-    plugins = ps: with ps; rec {
+    plugins = ps: _super: with ps; rec {
       nixops-aws = callPackage ./plugins/nixops-aws.nix { };
       nixops-digitalocean = callPackage ./plugins/nixops-digitalocean.nix { };
       nixops-encrypted-links = callPackage ./plugins/nixops-encrypted-links.nix { };
@@ -35,7 +35,8 @@ let
       nixopsvbox = nixops-vbox;
     };
 
-    availablePlugins = this.plugins this.python.pkgs;
+    # We should not reapply the overlay, but it tends to work out. (It's been this way since poetry2nix was dropped.)
+    availablePlugins = this.plugins this.python.pkgs this.python.pkgs;
 
     selectedPlugins = [];
 
@@ -73,6 +74,15 @@ let
       overrideAttrs = f: this.extend (this: oldThis: {
         rawPackage = oldThis.rawPackage.overrideAttrs f;
       });
+      /**
+       * nixops.addAvailablePlugins: Overlay -> Package
+       *
+       * Add available plugins to the package. You probably also want to enable
+       * them with the `withPlugins` method.
+       */
+      addAvailablePlugins = newPlugins: this.extend (finalThis: oldThis: {
+        plugins = lib.composeExtensions oldThis.plugins newPlugins;
+      });
     };
 
     package = lib.lazyDerivation { outputs = [ "out" "dist" ]; derivation = this.rawPackage; } // this.extraPackageAttrs;
