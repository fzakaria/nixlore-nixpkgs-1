From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] haskellPackages.trasa: mark as broken
Date: Wed, 09 Apr 2025 19:22:42 +0000
Message-ID: <397451.patch.2da805c1228f@nixpkgs.nixlore.dev>
In-Reply-To: <397451@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451/commits/2da805c1228f20cfe931a32e786e3204680de3ba
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jailbreak doesn't help, no patches available either.
---
 .../haskell-modules/configuration-hackage2nix/broken.yaml  | 1 +
 .../configuration-hackage2nix/transitive-broken.yaml       | 5 +++++
 pkgs/development/haskell-modules/hackage-packages.nix      | 7 +++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index e17ed3711182..a1e0610d11cc 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -5908,6 +5908,7 @@ broken-packages:
   - transient # failure in job https://hydra.nixos.org/build/233221557 at 2023-09-02
   - translatable-intset # failure in job https://hydra.nixos.org/build/233252531 at 2023-09-02
   - translate # failure in job https://hydra.nixos.org/build/233239029 at 2023-09-02
+  - trasa # failure in job https://hydra.nixos.org/build/294586179 at 2025-04-09
   - traverse-code # failure in job https://hydra.nixos.org/build/233236749 at 2023-09-02
   - travis # failure in job https://hydra.nixos.org/build/233230706 at 2023-09-02
   - travis-meta-yaml # failure in job https://hydra.nixos.org/build/233251064 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 2693edaa6840..94ced3a94c0b 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -3471,7 +3471,12 @@ dont-distribute-packages:
  - transient-universe
  - transient-universe-tls
  - translate-cli
+ - trasa-client
+ - trasa-extra
  - trasa-form
+ - trasa-reflex
+ - trasa-server
+ - trasa-th
  - traversal-template
  - treemap-html-tools
  - treersec
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 6621cd99d90c..d41ec2baf8f0 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -674949,6 +674949,8 @@ self: {
       ];
       description = "Type Safe Web Routing";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -674984,6 +674986,7 @@ self: {
       ];
       description = "Type safe http requests";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -675025,6 +675028,7 @@ self: {
       ];
       description = "Extra functions for trasa";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -675106,6 +675110,7 @@ self: {
       ];
       description = "Reactive Type Safe Routing";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -675141,6 +675146,7 @@ self: {
       ];
       description = "Type safe web server";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -675170,6 +675176,7 @@ self: {
       ];
       description = "Template Haskell to generate trasa routes";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
