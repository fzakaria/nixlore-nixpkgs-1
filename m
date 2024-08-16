From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] elm.hs96Pkgs: remove with statements
Date: Fri, 16 Aug 2024 21:29:35 +0000
Message-ID: <335232.patch.37a0bd368a42@nixpkgs.nixlore.dev>
In-Reply-To: <335232@nixpkgs.nixlore.dev>
References: <335232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335232/commits/37a0bd368a42b7f5806a8c5c27cbf5ae36da600c
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/packages/ghc9_6/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/elm/packages/ghc9_6/default.nix b/pkgs/development/compilers/elm/packages/ghc9_6/default.nix
index 0c30c9bea728..9fdc0e72f127 100644
--- a/pkgs/development/compilers/elm/packages/ghc9_6/default.nix
+++ b/pkgs/development/compilers/elm/packages/ghc9_6/default.nix
@@ -1,8 +1,9 @@
 { pkgs, lib, makeWrapper, nodejs, fetchElmDeps }:
 
 self: pkgs.haskell.packages.ghc96.override {
-  overrides = self: super: with pkgs.haskell.lib.compose; with lib;
+  overrides = self: super:
     let
+      inherit (pkgs.haskell.lib.compose) overrideCabal;
       elmPkgs = rec {
         elm = overrideCabal
           (drv: {
@@ -21,8 +22,8 @@ self: pkgs.haskell.packages.ghc96.override {
 
             description = "Delightful language for reliable webapps";
             homepage = "https://elm-lang.org/";
-            license = licenses.bsd3;
-            maintainers = with maintainers; [ domenkozar turbomack ];
+            license = lib.licenses.bsd3;
+            maintainers = with lib.maintainers; [ domenkozar turbomack ];
           })
           (self.callPackage ./elm { });
 
