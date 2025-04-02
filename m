From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal_1_14: drop
Date: Wed, 02 Apr 2025 14:24:27 +0000
Message-ID: <395500.patch.fe1a6e383e5a@nixpkgs.nixlore.dev>
In-Reply-To: <395500@nixpkgs.nixlore.dev>
References: <395500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395500/commits/fe1a6e383e5a4d3925e182c998b81f78ccec8bc8
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We no longer need to keep around the latest version released with a
stable NixOS since Crystal has been at 1.x for a while now.

Most software in nixpkgs should be able to be built with the latest
version of Crystal. Software depending on internal APIs should have
their build failures reported upstream since other distributions won't
ship older versions of Crystal.
---
 pkgs/development/compilers/crystal/default.nix | 10 ----------
 pkgs/top-level/aliases.nix                     |  1 +
 pkgs/top-level/all-packages.nix                |  1 -
 3 files changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index f87a4a0ab37d..70075782c456 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -29,8 +29,6 @@
   zlib,
 }:
 
-# We need to keep around at least the latest version released with a stable
-# NixOS
 let
   archs = {
     x86_64-linux = "linux-x86_64";
@@ -301,14 +299,6 @@ rec {
     llvmPackages = llvmPackages_15;
   };
 
-  crystal_1_14 = generic {
-    version = "1.14.1";
-    sha256 = "sha256-cQWK92BfksOW8GmoXn4BmPGJ7CLyLAeKccOffQMh5UU=";
-    binary = binaryCrystal_1_10;
-    llvmPackages = llvmPackages_18;
-    doCheck = false; # Some compiler spec problems on x86-64_linux with the .0 release
-  };
-
   crystal_1_15 = generic {
     version = "1.15.1";
     sha256 = "sha256-L/Q8yZdDq/wn4kJ+zpLfi4pxznAtgjxTCbLnEiCC2K0=";
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7808fc468fef..650bf3fd19d9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -433,6 +433,7 @@ mapAliases {
   crystal_1_8 = throw "'crystal_1_8' has been removed as it is obsolete and no longer used in the tree. Consider using 'crystal' instead"; # Added 2025-02-13
   crystal_1_9 = throw "'crystal_1_9' has been removed as it is obsolete and no longer used in the tree. Consider using 'crystal' instead"; # Added 2025-02-13
   crystal_1_12 = throw "'crystal_1_12' has been removed as it is obsolete and no longer used in the tree. Consider using 'crystal' instead"; # Added 2025-02-19
+  crystal_1_14 = throw "'crystal_1_14' has been removed as it is obsolete and no longer used in the tree. Consider using 'crystal' instead"; # Added 2025-04-02
   clash-geoip = throw "'clash-geoip' has been removed. Consider using 'dbip-country-lite' instead."; # added 2024-10-19
   clash-verge = throw "'clash-verge' has been removed, as it was broken and unmaintained. Consider using 'clash-verge-rev' or 'clash-nyanpasu' instead"; # Added 2024-09-17
   clasp = clingo; # added 2022-12-22
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b6f0798ba1e4..845f2a4719d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5951,7 +5951,6 @@ with pkgs;
 
   inherit (darwin.apple_sdk_11_0.callPackage ../development/compilers/crystal { })
     crystal_1_11
-    crystal_1_14
     crystal_1_15
     crystal
     ;
