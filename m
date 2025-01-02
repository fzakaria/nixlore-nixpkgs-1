From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.cabal-install: suppress error of missing local index
Date: Thu, 02 Jan 2025 05:26:32 +0000
Message-ID: <370128.patch.6b9fe1cd61ac@nixpkgs.nixlore.dev>
In-Reply-To: <370128@nixpkgs.nixlore.dev>
References: <370128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370128/commits/6b9fe1cd61ac2916be220e8cbae4b5d7167ba59c
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 9bf3d526ab87..82377d1ffe00 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1389,6 +1389,16 @@ self: super: builtins.intersectAttrs super {
     '';
     hydraPlatforms = pkgs.lib.platforms.all;
     broken = false;
+    patches = old.patches or [ ] ++ [
+      (pkgs.fetchpatch {
+        # related: https://github.com/haskell/cabal/issues/10504
+        name = "suppress-error-about-missing-local-index.patch";
+        url = "https://github.com/haskell/cabal/commit/d58a75ef4adab36688878420cc9e2c25bca41ec4.patch";
+        hash = "sha256-IZ+agNNN9AcIJBBsT30LAkAXCAoYKF+kIhccGPFdm+8=";
+        stripLen = 1;
+        includes = [ "src/Distribution/Client/IndexUtils.hs" ];
+      })
+    ];
   }) super.cabal-install;
 
   tailwind = addBuildDepend
