From: "tv" <tv@krebsco.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.mason: unbreak
Date: Tue, 15 Jul 2025 11:53:50 +0000
Message-ID: <425403.patch.5260d68085b8@nixpkgs.nixlore.dev>
In-Reply-To: <425403@nixpkgs.nixlore.dev>
References: <425403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425403/commits/5260d68085b8f76ade477f310a01b8d2236391f5
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix     | 4 ++++
 .../haskell-modules/configuration-hackage2nix/broken.yaml     | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix         | 2 --
 3 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 816222eed545..d6bd8bc4302a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -544,6 +544,10 @@ with haskellLib;
   # https://github.com/essandess/adblock2privoxy/pull/43
   adblock2privoxy = doJailbreak super.adblock2privoxy;
 
+  # 2025-07-15: Relax version constraints (network < 3.2)
+  # Fixed upstream, but unreleased: https://github.com/fumieval/mason/pull/14
+  mason = (warnAfterVersion "0.2.6") (doJailbreak super.mason);
+
   # Missing test file https://gitlab.com/dpwiz/hs-jpeg-turbo/-/issues/1
   jpeg-turbo = dontCheck super.jpeg-turbo;
   JuicyPixels-jpeg-turbo = dontCheck super.JuicyPixels-jpeg-turbo;
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 858fdec167ff..eda038782976 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -3914,7 +3914,6 @@ broken-packages:
   - marshal-contt # failure in job https://hydra.nixos.org/build/233231755 at 2023-09-02
   - marvin-interpolate # failure in job https://hydra.nixos.org/build/233201000 at 2023-09-02
   - MASMGen # failure in job https://hydra.nixos.org/build/233213454 at 2023-09-02
-  - mason # failure in job https://hydra.nixos.org/build/295095242 at 2025-04-22
   - massiv-scheduler # failure in job https://hydra.nixos.org/build/233196778 at 2023-09-02
   - massiv-serialise # failure in job https://hydra.nixos.org/build/233242284 at 2023-09-02
   - master-plan # failure in job https://hydra.nixos.org/build/233208718 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index e806894c7baa..258b2c2343f9 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -437632,8 +437632,6 @@ self: {
       ];
       description = "Fast and extensible bytestring builder";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
