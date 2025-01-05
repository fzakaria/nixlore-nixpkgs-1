From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] tamarin-prover: don't mix and match callPackage approaches
Date: Sun, 05 Jan 2025 01:30:48 +0000
Message-ID: <371032.patch.6c43fcf0102e@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032/commits/6c43fcf0102e1e2cfa76a60e730ad24a4bf5bbd3
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking haskellPackages as an input will always (even when using, e.g.
haskell.packages.ghc810.callPackage) return pkgs.haskellPackages. To
prevent a mismatch between haskellPackages and mkDerivation in
tamarin-prover, just use pkgs.callPackage.
---
 pkgs/applications/science/logic/tamarin-prover/default.nix | 3 ++-
 pkgs/top-level/all-packages.nix                            | 4 +---
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/logic/tamarin-prover/default.nix b/pkgs/applications/science/logic/tamarin-prover/default.nix
index 2dac1f012c9e..4c6c20fe80c8 100644
--- a/pkgs/applications/science/logic/tamarin-prover/default.nix
+++ b/pkgs/applications/science/logic/tamarin-prover/default.nix
@@ -1,6 +1,5 @@
 {
   haskellPackages,
-  mkDerivation,
   fetchFromGitHub,
   lib,
   stdenv,
@@ -13,6 +12,8 @@
 }:
 
 let
+  inherit (haskellPackages) mkDerivation;
+
   version = "1.10.0";
   src = fetchFromGitHub {
     owner = "tamarin-prover";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 34d4f887d201..7d0afb811c7c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6141,9 +6141,7 @@ with pkgs;
   spicedb-zed = callPackage ../servers/spicedb/zed.nix { };
 
   tamarin-prover =
-    (haskellPackages.callPackage ../applications/science/logic/tamarin-prover {
-      # NOTE: do not use the haskell packages 'graphviz' and 'maude'
-      inherit maude which;
+    (callPackage ../applications/science/logic/tamarin-prover {
       graphviz = graphviz-nox;
     });
 
