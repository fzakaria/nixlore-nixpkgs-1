From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm: simplify the `mkPackage` helper
Date: Wed, 10 Jul 2024 14:52:12 +0000
Message-ID: <326138.patch.46d30329ab7a@nixpkgs.nixlore.dev>
In-Reply-To: <326138@nixpkgs.nixlore.dev>
References: <326138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326138/commits/46d30329ab7ac2593b01667a75c6de75b0797227
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index fa6008e807b0..ea0bba9d6ff3 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -38,17 +38,10 @@ let
       version ? null,
     }@args:
     let
-      args' = {
-        name = null;
-        officialRelease = null;
-        gitRelease = null;
-        monorepoSrc = null;
-        version = null;
-      } // args;
       inherit
         (import ./common/common-let.nix {
           inherit lib;
-          inherit (args') gitRelease officialRelease version;
+          inherit gitRelease officialRelease version;
         })
         releaseInfo
         ;
@@ -68,7 +61,7 @@ let
         else
           stdenv; # does not build with gcc13
       inherit bootBintoolsNoLibc bootBintools;
-      inherit (args')
+      inherit
         officialRelease
         gitRelease
         monorepoSrc
