From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] haskell.packages.ghc9121.alex: workaround incorrect datadir in tests
Date: Mon, 27 Jan 2025 13:33:01 +0000
Message-ID: <377308.patch.6b0206740ba4@nixpkgs.nixlore.dev>
In-Reply-To: <377308@nixpkgs.nixlore.dev>
References: <377308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377308/commits/6b0206740ba438210f7540f7bff7f5756440520e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-9.12.x.nix         | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 6a7d31513dd8..a54ed8a22554 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -67,4 +67,13 @@ self: super: {
 
   # Test suite issues
   call-stack = dontCheck super.call-stack; # https://github.com/sol/call-stack/issues/19
+
+  # Cabal 3.14 regression (incorrect datadir in tests): https://github.com/haskell/cabal/issues/10717
+  alex = overrideCabal (drv: {
+    preCheck =
+      drv.preCheck or ""
+      + ''
+        export alex_datadir="$(pwd)/data"
+      '';
+  }) super.alex;
 }
