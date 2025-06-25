From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] lib/systems: drop `gnu64_simplekernel`
Date: Wed, 25 Jun 2025 14:28:45 +0000
Message-ID: <419895.patch.76c15a7e9e59@nixpkgs.nixlore.dev>
In-Reply-To: <419895@nixpkgs.nixlore.dev>
References: <419895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419895/commits/76c15a7e9e59c83d7069665c7dc4f25398a75286
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was unused apart from a commented‐out test, and we’re moving
away from specifying kernel configuration in the platform structure.
---
 lib/systems/examples.nix    | 1 -
 lib/systems/platforms.nix   | 4 ----
 pkgs/test/cross/default.nix | 1 -
 3 files changed, 6 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index e7e5d502ad5d..8fd41a45435b 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -135,7 +135,6 @@ rec {
   gnu64 = {
     config = "x86_64-unknown-linux-gnu";
   };
-  gnu64_simplekernel = gnu64 // platforms.pc_simplekernel; # see test/cross/default.nix
   gnu32 = {
     config = "i686-unknown-linux-gnu";
   };
diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 69f4d8b4a28d..f08384391824 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -18,10 +18,6 @@ rec {
     };
   };
 
-  pc_simplekernel = lib.recursiveUpdate pc {
-    linux-kernel.autoModules = false;
-  };
-
   powernv = {
     linux-kernel = {
       name = "PowerNV";
diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
index 8035abbc2902..193863c1739e 100644
--- a/pkgs/test/cross/default.nix
+++ b/pkgs/test/cross/default.nix
@@ -184,7 +184,6 @@ let
       pkgs.pkgsMusl.stdenv
       pkgs.pkgsLLVM.stdenv
       pkgs.pkgsStatic.bash
-      #pkgs.pkgsCross.gnu64_simplekernel.bash   # https://github.com/NixOS/nixpkgs/issues/264989
       pkgs.pkgsCross.arm-embedded.stdenv
       pkgs.pkgsCross.sheevaplug.stdenv # for armv5tel
       pkgs.pkgsCross.raspberryPi.stdenv # for armv6l
