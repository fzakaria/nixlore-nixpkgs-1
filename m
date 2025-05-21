From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hs-pkpass: unbreak
Date: Wed, 21 May 2025 01:37:22 +0000
Message-ID: <409250.patch.ae58cc7b0eb2@nixpkgs.nixlore.dev>
In-Reply-To: <409250@nixpkgs.nixlore.dev>
References: <409250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409250/commits/ae58cc7b0eb2b2eb1f39ea047a8910db9b4f10dc
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes hs-pkpass, a very useful library, which sadly has not been updated since 2012
---
 .../haskell-modules/configuration-common.nix      | 15 +++++++++++++++
 .../transitive-broken.yaml                        |  1 -
 .../haskell-modules/hackage-packages.nix          |  1 -
 3 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 54c180398aab..e8088c6c3b88 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3269,6 +3269,21 @@ self: super:
 
   # 2025-5-15: Too strict bounds on base <4.19, see: https://github.com/zachjs/sv2v/issues/317
   sv2v = doJailbreak super.sv2v;
+
+  # 2025-05-20: Latest release was in 2012 and still depends on filesystem-conduit
+  hs-pkpass = lib.pipe super.hs-pkpass [
+    (overrideSrc {
+      version = "unstable-2023-03-07";
+      src = pkgs.fetchFromGitHub {
+        owner = "digitallyinduced";
+        repo = "hs-pkpass";
+        rev = "f829f3e3e287e462caaed154390426680f902a45";
+        hash = "sha256-X2HAkvuOqwd1HgF3wxai8VRVuI1j5usXxviZ9ocm5us=";
+      };
+    })
+    (pkg: pkg.overrideScope (_: _: { filesystem-conduit = null; }))
+    (addBuildDepend super.conduit-extra)
+  ];
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index e50a2361a3db..2002761e1ea2 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -1612,7 +1612,6 @@ dont-distribute-packages:
  - hs-functors
  - hs-gen-iface
  - hs-ix
- - hs-pkpass
  - hs-profunctors
  - hs-sdl-term-emulator
  - hs2ats
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index d464ec9963a4..1465334820e4 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -346223,7 +346223,6 @@ self: {
       ];
       description = "A library for Passbook pass creation & signing";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       maintainers = [ lib.maintainers.mpscholten ];
     }
   ) { };
