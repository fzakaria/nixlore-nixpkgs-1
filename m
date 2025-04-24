From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] haskellPackages.ogma-cli: provide built executable for test suite
Date: Thu, 24 Apr 2025 19:01:15 +0000
Message-ID: <401526.patch.188a8e576242@nixpkgs.nixlore.dev>
In-Reply-To: <401526@nixpkgs.nixlore.dev>
References: <401526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401526/commits/188a8e57624252df760bd492a63a0e65054dea81
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 83f74bc640db..cc5b50fe65e8 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -784,6 +784,14 @@ builtins.intersectAttrs super {
       pkgs.z3
     ];
   }) super.copilot-libraries;
+  # tests need to execute the built executable
+  ogma-cli = overrideCabal (drv: {
+    preCheck =
+      ''
+        export PATH=dist/build/ogma:$PATH
+      ''
+      + (drv.preCheck or "");
+  }) super.ogma-cli;
 
   # Expects z3 to be on path so we replace it with a hard
   #
