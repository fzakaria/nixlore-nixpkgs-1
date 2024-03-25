From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] Avoid top-level `with ...;` in pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
Date: Mon, 25 Mar 2024 21:11:07 +0000
Message-ID: <299015.patch.1c9c88b44e43@nixpkgs.nixlore.dev>
In-Reply-To: <299015@nixpkgs.nixlore.dev>
References: <299015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299015/commits/1c9c88b44e436954271d0f8bc328ab6acd4ebe92
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-9.6.x.nix     | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index fcd97a908af5..1bf3dc58e09d 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -1,7 +1,5 @@
 { pkgs, haskellLib }:
 
-with haskellLib;
-
 let
   inherit (pkgs) lib;
 
@@ -17,8 +15,19 @@ let
 
   # Workaround for a ghc-9.6 issue: https://gitlab.haskell.org/ghc/ghc/-/issues/23392
   disableParallelBuilding = overrideCabal (drv: { enableParallelBuilding = false; });
+
+  inherit (haskellLib)
+    appendConfigureFlag
+    appendPatch
+    appendPatches
+    doDistribute
+    dontCheck
+    doJailbreak
+    overrideCabal
+    ;
 in
 
+
 self: super: {
   llvmPackages = lib.dontRecurseIntoAttrs self.ghc.llvmPackages;
 
