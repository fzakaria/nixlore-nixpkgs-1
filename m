From: "Paul-Nicolas Madelaine" <pnm@pnm.tf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fstar: don't propagate everything
Date: Fri, 22 Dec 2023 00:20:46 +0000
Message-ID: <275924.patch.4f8f4d90c9ae@nixpkgs.nixlore.dev>
In-Reply-To: <275924@nixpkgs.nixlore.dev>
References: <275924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275924/commits/4f8f4d90c9ae45ea612f00fe5d2f0deecc189be6
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/fstar/default.nix | 2 +-
 pkgs/development/compilers/fstar/dune.nix    | 5 ++++-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/fstar/default.nix b/pkgs/development/compilers/fstar/default.nix
index 92c6c6655efa..f570777d4d41 100644
--- a/pkgs/development/compilers/fstar/default.nix
+++ b/pkgs/development/compilers/fstar/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
     removeReferencesTo
   ];
 
-  propagatedBuildInputs = fstarDune.buildInputs;
+  inherit (fstarDune) propagatedBuildInputs;
 
   dontBuild = true;
 
diff --git a/pkgs/development/compilers/fstar/dune.nix b/pkgs/development/compilers/fstar/dune.nix
index 974bfd7979af..ef2d82647a1b 100644
--- a/pkgs/development/compilers/fstar/dune.nix
+++ b/pkgs/development/compilers/fstar/dune.nix
@@ -32,8 +32,11 @@ buildDunePackage {
   ];
 
   buildInputs = [
-    batteries
     memtrace
+  ];
+
+  propagatedBuildInputs = [
+    batteries
     menhirLib
     pprint
     ppx_deriving
