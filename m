From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hercules-ci-agent_assume...: Override largely irrelevant CVE-2024-27297
Date: Thu, 07 Mar 2024 17:10:54 +0000
Message-ID: <294094.patch.3c40d850945c@nixpkgs.nixlore.dev>
In-Reply-To: <294094@nixpkgs.nixlore.dev>
References: <294094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294094/commits/3c40d850945c4be5b460e8ad013aa291fccdce09
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is safe to use 2.16 for evaluation and talking to the daemon,
which is how it's used when you're using a nix-daemon.

Specifically, this means that it is safe on NixOS and on other
multi-user installations.
---
 .../hercules-ci-agent/common.nix                       |  6 +++++-
 pkgs/development/haskell-modules/configuration-nix.nix |  3 ++-
 .../hercules-ci-agent/default.nix                      |  2 +-
 pkgs/top-level/aliases.nix                             |  6 ++++++
 pkgs/top-level/all-packages.nix                        | 10 +++++++++-
 5 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
index ea9b5ffbf43c..e2d76fb4ae8c 100644
--- a/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
+++ b/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
@@ -50,7 +50,11 @@ in
         Package containing the bin/hercules-ci-agent executable.
       '';
       type = types.package;
-      default = pkgs.hercules-ci-agent;
+      default =
+        # hercules-ci-agent performs its builds through the nix-daemon, so as
+        # long as nix-daemon used and up to date, we can safely use 2.16 for evaluation.
+        # (nix-daemon comes from nix.package; default value is safe)
+        pkgs.hercules-ci-agent_only_safe_with_daemon;
       defaultText = literalExpression "pkgs.hercules-ci-agent";
     };
     settings = mkOption {
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 770300da612e..6f30e27f25d1 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1115,10 +1115,11 @@ self: super: builtins.intersectAttrs super {
 
   hercules-ci-agent = super.hercules-ci-agent.override { nix = self.hercules-ci-cnix-store.passthru.nixPackage; };
   hercules-ci-cnix-expr = addTestToolDepend pkgs.git (super.hercules-ci-cnix-expr.override { nix = self.hercules-ci-cnix-store.passthru.nixPackage; });
+  hercules-ci-cnix-store-nix = pkgs.nixVersions.nix_2_16;
   hercules-ci-cnix-store = overrideCabal
     (old: {
       passthru = old.passthru or { } // {
-        nixPackage = pkgs.nixVersions.nix_2_16;
+        nixPackage = self.hercules-ci-cnix-store-nix;
       };
     })
     (super.hercules-ci-cnix-store.override {
diff --git a/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix b/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix
index c5c52d29d3aa..f1a4566442ad 100644
--- a/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix
+++ b/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix
@@ -54,7 +54,7 @@ in pkg.overrideAttrs (finalAttrs: o: {
           fileSystems."/".device = "bogus";
           services.hercules-ci-agent = {
             enable = true;
-            package = pkgs.hercules-ci-agent;
+            # package = pkgs.hercules-ci-agent;
             settings = {
               workDirectory = "/var/tmp/hci";
               binaryCachesPath = "/var/keys/binary-caches.json";
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 09cf30781686..9eaad27fff77 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -362,6 +362,12 @@ mapAliases ({
   haxe_3_2 = throw "'haxe_3_2' has been removed because it is old and no longer used by any packages in nixpkgs"; # Added 2023-03-15
   haxe_3_4 = throw "'haxe_3_4' has been removed because it is old and no longer used by any packages in nixpkgs"; # Added 2023-03-15
   hepmc = throw "'hepmc' has been renamed to/replaced by 'hepmc2'"; # Converted to throw 2023-09-10
+  hercules-ci-agent = throw ''
+    If you are using a Nix daemon, you are *not* vulnerable to CVE-2024-27297,
+    despite hercules-ci-agent using that version for evaluation.
+    If you'd like to continue using hercules-ci-agent 0.9, use the package
+    hercules-ci-agent_only_safe_with_daemon while we work on a backport.
+  '';
   hip = throw "'hip' has been removed in favor of 'rocmPackages.clr'"; # Added 2023-10-08
   hipcc = throw "'hipcc' has been replaced with 'rocmPackages.hipcc'"; # Added 2023-10-08
   hipify = throw "'hipify' has been replaced with 'rocmPackages.hipify'"; # Added 2023-10-08
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2da2cafbe7f..1149e8fa3781 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20785,7 +20785,15 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AudioUnit CoreAudio CoreServices;
   };
 
-  hercules-ci-agent = callPackage ../development/tools/continuous-integration/hercules-ci-agent { };
+  hercules-ci-agent_only_safe_with_daemon = callPackage ../development/tools/continuous-integration/hercules-ci-agent {
+    haskellPackages = haskellPackages.extend (self: super: {
+      hercules-ci-cnix-store-nix = nixVersions.nix_2_16.overrideAttrs (old: {
+        meta = old.meta // {
+          knownVulnerabilities = lib.filter (vuln: vuln != "CVE-2024-27297") old.meta.knownVulnerabilities;
+        };
+      });
+    });
+  };
 
   hci = callPackage ../development/tools/continuous-integration/hci { };
 
