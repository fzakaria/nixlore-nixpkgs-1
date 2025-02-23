From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maintainers: drop srid
Date: Sun, 23 Feb 2025 00:49:03 +0000
Message-ID: <384382.patch.64f738dc58a3@nixpkgs.nixlore.dev>
In-Reply-To: <384382@nixpkgs.nixlore.dev>
References: <384382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384382/commits/64f738dc58a3f8630cdc745391c28cbae5313a3d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Banned from the community on 2023-11-14.
---
 maintainers/maintainer-list.nix                            | 7 -------
 pkgs/by-name/ni/nix-health/package.nix                     | 5 +----
 pkgs/by-name/ni/nixci/package.nix                          | 1 -
 .../haskell-modules/configuration-hackage2nix/main.yaml    | 3 ---
 pkgs/development/haskell-modules/hackage-packages.nix      | 2 --
 5 files changed, 1 insertion(+), 17 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3d5ce0f4d991..af09120bba5f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22219,13 +22219,6 @@
     githubId = 219362;
     name = "Sarah Brofeldt";
   };
-  srid = {
-    email = "srid@srid.ca";
-    matrix = "@srid:matrix.org";
-    github = "srid";
-    githubId = 3998;
-    name = "Sridhar Ratnakumar";
-  };
   srounce = {
     name = "Samuel Rounce";
     email = "me@samuelrounce.co.uk";
diff --git a/pkgs/by-name/ni/nix-health/package.nix b/pkgs/by-name/ni/nix-health/package.nix
index 26f390b09201..ab6cf7acfec3 100644
--- a/pkgs/by-name/ni/nix-health/package.nix
+++ b/pkgs/by-name/ni/nix-health/package.nix
@@ -42,10 +42,7 @@ rustPlatform.buildRustPackage rec {
     description = "Check the health of your Nix setup";
     homepage = "https://github.com/juspay/nix-health";
     license = licenses.asl20;
-    maintainers = with maintainers; [
-      srid
-      shivaraj-bh
-    ];
+    maintainers = with maintainers; [ shivaraj-bh ];
     mainProgram = "nix-health";
   };
 }
diff --git a/pkgs/by-name/ni/nixci/package.nix b/pkgs/by-name/ni/nixci/package.nix
index 1957cfcda026..458a03ade240 100644
--- a/pkgs/by-name/ni/nixci/package.nix
+++ b/pkgs/by-name/ni/nixci/package.nix
@@ -63,7 +63,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/srid/nixci";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
-      srid
       shivaraj-bh
       rsrohitsingh682
     ];
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 447df2a7ce02..50a0aa0110ea 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -445,9 +445,6 @@ package-maintainers:
     - ttn-client
     - update-nix-fetchgit
     - zre
-  srid:
-    - ema
-    - emanote
   sternenseemann:
     # also maintain upstream package
     - cabal2nix
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 0276b44a4bc9..09d46c1033ca 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -100901,7 +100901,6 @@ self: {
        ];
        description = "Static site generator library with hot reload";
        license = lib.licenses.agpl3Only;
-       maintainers = [ lib.maintainers.srid ];
      }) {};
 
   "ema-extra" = callPackage
@@ -101220,7 +101219,6 @@ self: {
        license = lib.licenses.agpl3Only;
        badPlatforms = [ "x86_64-darwin" ];
        mainProgram = "emanote";
-       maintainers = [ lib.maintainers.srid ];
      }) {};
 
   "embed-config" = callPackage
