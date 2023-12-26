From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.ghc810.mod: remove invalid attribute
Date: Tue, 26 Dec 2023 23:10:13 +0000
Message-ID: <276995.patch.762aac856a1f@nixpkgs.nixlore.dev>
In-Reply-To: <276995@nixpkgs.nixlore.dev>
References: <276995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276995/commits/762aac856a1fe03669fca103eeddb42e3de815e3
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

THe attribute definition refers already deleted package:

    nix-repl> haskell.packages.ghc810.mod
    error: attribute 'mod_0_1_2_2' missing
---
 pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
index c541c852df36..726f533c41cd 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
@@ -105,7 +105,6 @@ self: super: {
   ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_2_1_1;
   ghc-lib = doDistribute self.ghc-lib_9_2_8_20230729;
 
-  mod = super.mod_0_1_2_2;
   path-io = doJailbreak super.path-io;
 
 
