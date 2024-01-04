From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/50] haskellPackages.fourmolu_0_14_*: don't test in all package sets
Date: Thu, 04 Jan 2024 10:48:13 +0000
Message-ID: <278674.patch.ef6d05eb1b22@nixpkgs.nixlore.dev>
In-Reply-To: <278674@nixpkgs.nixlore.dev>
References: <278674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278674/commits/ef6d05eb1b223866a46fc9d3f7dc0664641402d3
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages are too tightly coupled to GHC/Cabal
---
 pkgs/development/haskell-modules/configuration-nix.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index aee56bed3ece..ba5b19157f4c 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1223,7 +1223,6 @@ self: super: builtins.intersectAttrs super {
         preCheck = drv.preCheck or "" + ''
           export PATH="$PWD/dist/build/fourmolu:$PATH"
         '';
-        hydraPlatforms = lib.platforms.all; # also test versioned attributes
       });
     in
 
