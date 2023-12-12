From: "sorki" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.scat, haskellPackages.selda: drop hydraPlatforms = lib.platforms.none
Date: Tue, 12 Dec 2023 11:06:44 +0000
Message-ID: <273749.patch.a34bf83ea3df@nixpkgs.nixlore.dev>
In-Reply-To: <273749@nixpkgs.nixlore.dev>
References: <273749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273749/commits/a34bf83ea3df1664ef249436c75fe21b883aa292
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so it gets built by hydra after unbreak

(cherry picked from commit a042857c78eae9eca028964b68a4b6aa612ccf6c)
---
 pkgs/development/haskell-modules/hackage-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index b50a6923c197..edd1cddca4dc 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -262792,7 +262792,6 @@ self: {
        description = "Generates unique passwords for various websites from a single password";
        license = lib.licenses.bsd3;
        platforms = lib.platforms.x86;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "scat";
      }) {};
 
@@ -265108,7 +265107,6 @@ self: {
        ];
        description = "Multi-backend, high-level EDSL for interacting with SQL databases";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "selda-json" = callPackage
