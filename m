From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 81/81] haskellPackages: mark failing builds as broken
Date: Thu, 07 Nov 2024 16:50:15 +0000
Message-ID: <354270.patch.e4307e63cd66@nixpkgs.nixlore.dev>
In-Reply-To: <354270@nixpkgs.nixlore.dev>
References: <354270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354270/commits/e4307e63cd66655cdee85c6ec2c9f1133d47c281
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/broken.yaml              |  5 +++++
 pkgs/development/haskell-modules/hackage-packages.nix  | 10 ++++++++++
 2 files changed, 15 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 0b0dfec280de..7301b7acb197 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -385,6 +385,7 @@ broken-packages:
   - bdo # failure in job https://hydra.nixos.org/build/233216486 at 2023-09-02
   - beamable # failure in job https://hydra.nixos.org/build/233211619 at 2023-09-02
   - beam # failure in job https://hydra.nixos.org/build/233213313 at 2023-09-02
+  - beam-automigrate # failure in job https://hydra.nixos.org/build/282936134 at 2024-12-24
   - beam-mysql # failure in job https://hydra.nixos.org/build/233253237 at 2023-09-02
   - beam-newtype-field # failure in job https://hydra.nixos.org/build/233206317 at 2023-09-02
   - bearriver # failure in job https://hydra.nixos.org/build/269669840 at 2024-08-19
@@ -746,6 +747,7 @@ broken-packages:
   - cgi-utils # failure in job https://hydra.nixos.org/build/233251773 at 2023-09-02
   - cgroup-rts-threads # failure in job https://hydra.nixos.org/build/233207888 at 2023-09-02
   - chalkboard # failure in job https://hydra.nixos.org/build/234453414 at 2023-09-13
+  - chakra # failure in job https://hydra.nixos.org/build/282936173 at 2024-12-24
   - chalmers-lava2000 # failure in job https://hydra.nixos.org/build/233239592 at 2023-09-02
   - changelog-d # failure in job https://hydra.nixos.org/build/252716175 at 2024-03-16
   - changelog-d # failure in job https://hydra.nixos.org/build/253689337 at 2024-03-31
@@ -1521,6 +1523,7 @@ broken-packages:
   - elm-websocket # failure in job https://hydra.nixos.org/build/233192201 at 2023-09-02
   - elocrypt # failure in job https://hydra.nixos.org/build/233229627 at 2023-09-02
   - ema-generics # failure in job https://hydra.nixos.org/build/233200038 at 2023-09-02
+  - email # deprecated, depends on outdated dependencies
   - emailaddress # failure in job https://hydra.nixos.org/build/233202700 at 2023-09-02
   - email-header # failure in job https://hydra.nixos.org/build/233243713 at 2023-09-02
   - email-postmark # failure in job https://hydra.nixos.org/build/233245426 at 2023-09-02
@@ -2247,6 +2250,7 @@ broken-packages:
   - hahp # failure in job https://hydra.nixos.org/build/233250101 at 2023-09-02
   - haiji # failure in job https://hydra.nixos.org/build/233232272 at 2023-09-02
   - hail # failure in job https://hydra.nixos.org/build/233219127 at 2023-09-02
+  - hailgun-send # failure in job https://hydra.nixos.org/build/282936164 at 2024-12-24
   - hairy # failure in job https://hydra.nixos.org/build/233226903 at 2023-09-02
   - hakaru # failure in job https://hydra.nixos.org/build/233231467 at 2023-09-02
   - hakismet # failure in job https://hydra.nixos.org/build/233212497 at 2023-09-02
@@ -3027,6 +3031,7 @@ broken-packages:
   - hx # failure in job https://hydra.nixos.org/build/233225223 at 2023-09-02
   - hxmppc # failure in job https://hydra.nixos.org/build/233253810 at 2023-09-02
   - HXQ # failure in job https://hydra.nixos.org/build/233218116 at 2023-09-02
+  - hxthelper # failure in job https://hydra.nixos.org/build/282936106 at 2024-12-24 (> 10 years since last release)
   - hxt-pickle-utils # failure in job https://hydra.nixos.org/build/233212654 at 2023-09-02
   - hyakko # failure in job https://hydra.nixos.org/build/233199297 at 2023-09-02
   - hydra # failure in job https://hydra.nixos.org/build/233212477 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index b41aec30584a..fbe4fee91533 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -47806,6 +47806,8 @@ self: {
        doHaddock = false;
        description = "DB migration library for beam, targeting Postgres";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "beam-core" = callPackage
@@ -64025,7 +64027,9 @@ self: {
        ];
        description = "A REST Web Api server template for building (micro)services";
        license = lib.licenses.mit;
+       hydraPlatforms = lib.platforms.none;
        mainProgram = "chakra-exe";
+       broken = true;
      }) {};
 
   "chalk" = callPackage
@@ -100160,6 +100164,8 @@ self: {
        ];
        description = "Sending eMail in Haskell made easy";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "email-header" = callPackage
@@ -136873,7 +136879,9 @@ self: {
        ];
        description = "A program to send emails throught the Mailgun api";
        license = lib.licenses.mit;
+       hydraPlatforms = lib.platforms.none;
        mainProgram = "hailgun-send";
+       broken = true;
      }) {};
 
   "hailgun-simple" = callPackage
@@ -171393,6 +171401,8 @@ self: {
        libraryHaskellDepends = [ base bytestring encoding hxt mtl ];
        description = "Helper functions for HXT";
        license = "LGPL";
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "hxweb" = callPackage
