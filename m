From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] haskellPackages.ConfigFile: mark as broken
Date: Wed, 09 Apr 2025 19:22:52 +0000
Message-ID: <397451.patch.052188b34e0b@nixpkgs.nixlore.dev>
In-Reply-To: <397451@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451/commits/052188b34e0b80b6c3f0bb35de24d1a9e71e8c48
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmaintained since 2014, no repository.
---
 .../haskell-modules/configuration-hackage2nix/broken.yaml    | 1 +
 .../configuration-hackage2nix/transitive-broken.yaml         | 3 +++
 pkgs/development/haskell-modules/hackage-packages.nix        | 5 +++++
 3 files changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index b5b26c764504..2acfcbdc7a54 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -917,6 +917,7 @@ broken-packages:
   - conf # failure in job https://hydra.nixos.org/build/233213738 at 2023-09-02
   - ConfigFileTH # failure in job https://hydra.nixos.org/build/233191126 at 2023-09-02
   - config-parser # failure in job https://hydra.nixos.org/build/233206136 at 2023-09-02
+  - ConfigFile # failure in job https://hydra.nixos.org/build/294581227 at 2025-04-09
   - Configurable # failure in job https://hydra.nixos.org/build/233200781 at 2023-09-02
   - configuration # failure in job https://hydra.nixos.org/build/233195399 at 2023-09-02
   - config-value-getopt # failure in job https://hydra.nixos.org/build/233204566 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 5db957949fb9..1f679a591c76 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -575,6 +575,7 @@ dont-distribute-packages:
  - azure-functions-worker
  - azure-service-api
  - azure-servicebus
+ - b9
  - babylon
  - backblaze-b2-hs
  - backdropper
@@ -1936,6 +1937,7 @@ dont-distribute-packages:
  - ihaskell-rlangqq
  - ihttp
  - imap
+ - imbib
  - imgurder
  - imj-animation
  - imj-base
@@ -2459,6 +2461,7 @@ dont-distribute-packages:
  - mysnapsession-example
  - mysql-haskell-openssl
  - mysql-simple-typed
+ - mywatch
  - mywork
  - n2o-web
  - nakadi-client
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 15b06201a525..79f5d4c5438c 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -7995,6 +7995,8 @@ self: {
       ];
       description = "Configuration file reading & writing";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -94958,6 +94960,7 @@ self: {
       ];
       description = "A tool and library for building virtual machine images";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "b9c";
     }
   ) { };
@@ -372054,6 +372057,7 @@ self: {
       ];
       description = "Minimalistic .bib reference manager.";
       license = "GPL";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "imbibatch";
     }
   ) { };
@@ -465045,6 +465049,7 @@ self: {
       ];
       description = "Web application to view and kill MySQL queries";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "mywatch";
     }
   ) { };
