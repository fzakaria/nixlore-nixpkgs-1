From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/40] dune-release: replace `git` with `gitMinimal`
Date: Sat, 04 Jan 2025 16:35:30 +0000
Message-ID: <370895.patch.1a91e2f24b01@nixpkgs.nixlore.dev>
In-Reply-To: <370895@nixpkgs.nixlore.dev>
References: <370895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370895/commits/1a91e2f24b014f14e81fb56032a3b88521120902
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/dune-release/default.nix | 9 ++++++---
 pkgs/top-level/ocaml-packages.nix                     | 2 +-
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/ocaml/dune-release/default.nix b/pkgs/development/tools/ocaml/dune-release/default.nix
index bd061e4bddf6..d402387a7778 100644
--- a/pkgs/development/tools/ocaml/dune-release/default.nix
+++ b/pkgs/development/tools/ocaml/dune-release/default.nix
@@ -19,7 +19,7 @@
   yojson,
   astring,
   opam,
-  git,
+  gitMinimal,
   findlib,
   mercurial,
   bzip2,
@@ -34,7 +34,7 @@ let
   runtimeInputs = [
     opam
     findlib
-    git
+    gitMinimal
     mercurial
     bzip2
     gnutar
@@ -78,7 +78,10 @@ buildDunePackage rec {
     astring
     fpath
   ];
-  nativeCheckInputs = [ odoc ];
+  nativeCheckInputs = [
+    odoc
+    gitMinimal
+  ];
   checkInputs = [ alcotest ] ++ runtimeInputs;
   doCheck = true;
 
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 093a0638c8c7..9f389c1be5dd 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -418,7 +418,7 @@ let
     dune-private-libs = callPackage ../development/ocaml-modules/dune-private-libs { };
 
     dune-release = callPackage ../development/tools/ocaml/dune-release {
-      inherit (pkgs) opam git mercurial coreutils gnutar bzip2;
+      inherit (pkgs) opam gitMinimal mercurial coreutils gnutar bzip2;
     };
 
     dune-rpc = callPackage ../development/ocaml-modules/dune-rpc { };
