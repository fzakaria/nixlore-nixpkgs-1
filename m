From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 81/87] haskellPackages.ghc-hie: disable versioned ghc tests
Date: Thu, 10 Jul 2025 21:35:18 +0000
Message-ID: <424162.patch.29e26c8b6e2f@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162/commits/29e26c8b6e2f1d0ea6e78260e15cde1dfb2b0f7b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc-hie has test targets for testing against a list of GHC versions. We
could in theory enable the test for the currently available GHC (it
succeeds), but it seems like hspecs pattern matching is not powerful
enough for this (with tasty you could probably do it).
---
 pkgs/development/haskell-modules/configuration-nix.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index addd37b41aef..5c5a46e167f5 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1343,6 +1343,13 @@ builtins.intersectAttrs super {
     (self.generateOptparseApplicativeCompletions [ "cloudy" ])
   ];
 
+  # We don't have multiple GHC versions to test against in PATH
+  ghc-hie = overrideCabal (drv: {
+    testFlags = drv.testFlags or [ ] ++ [
+      "--skip=/GHC.Iface.Ext.Binary/readHieFile"
+    ];
+  }) super.ghc-hie;
+
   # Wants running postgresql database accessible over ip, so postgresqlTestHook
   # won't work (or would need to patch test suite).
   domaindriven-core = dontCheck super.domaindriven-core;
