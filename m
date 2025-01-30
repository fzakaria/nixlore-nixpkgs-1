From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.doctest: fix build and tests on ghc 9.12
Date: Thu, 30 Jan 2025 07:35:31 +0000
Message-ID: <377911.patch.7425afaef040@nixpkgs.nixlore.dev>
In-Reply-To: <377911@nixpkgs.nixlore.dev>
References: <377911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377911/commits/7425afaef0408bcfddfba753e2b3d9bf8c5ca67a
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-ghc-9.12.x.nix              | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 581b4fef14bb..30459864e8f0 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -57,6 +57,28 @@ self: super: {
   unix = null;
   xhtml = null;
 
+  doctest = lib.pipe super.doctest [
+    (lib.warnIf (lib.versionAtLeast super.doctest.version "0.23.0.1")
+      "version override for haskell.packages.ghc912.doctest may no longer be needed"
+      (overrideSrc {
+        # Not yet on hackage: https://github.com/sol/doctest/pull/462
+        src = pkgs.fetchFromGitHub {
+          owner = "sol";
+          repo = "doctest";
+          rev = "77373c5d84cd5e59ea86ec30b9ada874f50fad9e";
+          hash = "sha256-nPfVDnHlKL2DYo9+IDKxA2AvRnjLQ8kr8YGHHD9APvM=";
+        };
+      })
+    )
+    (overrideCabal (drv: {
+      testFlags = drv.testFlags or [ ] ++ [
+        # These tests require cabal-install
+        "--skip=/Cabal.ReplOptions"
+      ];
+    }))
+    doDistribute
+  ];
+
   htree = doDistribute self.htree_0_2_0_0;
   tagged = doDistribute self.tagged_0_8_9;
   ghc-syntax-highlighter = doDistribute self.ghc-syntax-highlighter_0_0_13_0;
