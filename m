From: "Paul-Nicolas Madelaine" <pnm@pnm.tf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fstar: use kebab case
Date: Fri, 22 Dec 2023 00:20:47 +0000
Message-ID: <275924.patch.6b29683b2793@nixpkgs.nixlore.dev>
In-Reply-To: <275924@nixpkgs.nixlore.dev>
References: <275924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275924/commits/6b29683b27930bbd19cfb084103cbfd098f617b3
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/fstar/default.nix | 12 ++++++------
 pkgs/development/compilers/fstar/ulib.nix    |  4 ++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/fstar/default.nix b/pkgs/development/compilers/fstar/default.nix
index f570777d4d41..773a0dde281f 100644
--- a/pkgs/development/compilers/fstar/default.nix
+++ b/pkgs/development/compilers/fstar/default.nix
@@ -21,9 +21,9 @@ let
     hash = "sha256-ymoP5DvaLdrdwJcnhZnLEvwNxUFzhkICajPyK4lvacc=";
   };
 
-  fstarDune = ocamlPackages.callPackage ./dune.nix { inherit version src; };
+  fstar-dune = ocamlPackages.callPackage ./dune.nix { inherit version src; };
 
-  fstarLib = callPackage ./ulib.nix { inherit version src fstarDune z3; };
+  fstar-ulib = callPackage ./ulib.nix { inherit version src fstar-dune z3; };
 
 in
 
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
     removeReferencesTo
   ];
 
-  inherit (fstarDune) propagatedBuildInputs;
+  inherit (fstar-dune) propagatedBuildInputs;
 
   dontBuild = true;
 
@@ -45,8 +45,8 @@ stdenv.mkDerivation {
     mkdir $out
 
     CP="cp -r --no-preserve=mode"
-    $CP ${fstarDune}/* $out
-    $CP ${fstarLib}/* $out
+    $CP ${fstar-dune}/* $out
+    $CP ${fstar-ulib}/* $out
 
     PREFIX=$out make -C src/ocaml-output install-sides
 
@@ -55,7 +55,7 @@ stdenv.mkDerivation {
     remove-references-to -t '${ocamlPackages.ocaml}' $out/bin/fstar.exe
 
     substituteInPlace $out/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib/fstar/dune-package \
-      --replace ${fstarDune} $out
+      --replace ${fstar-dune} $out
 
     installShellCompletion --bash .completion/bash/fstar.exe.bash
     installShellCompletion --fish .completion/fish/fstar.exe.fish
diff --git a/pkgs/development/compilers/fstar/ulib.nix b/pkgs/development/compilers/fstar/ulib.nix
index fac9bf954fb9..4390a7bdb55e 100644
--- a/pkgs/development/compilers/fstar/ulib.nix
+++ b/pkgs/development/compilers/fstar/ulib.nix
@@ -1,4 +1,4 @@
-{ fstarDune
+{ fstar-dune
 , src
 , stdenv
 , version
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
 
   postPatch = ''
     mkdir -p bin
-    cp ${fstarDune}/bin/fstar.exe bin
+    cp ${fstar-dune}/bin/fstar.exe bin
     patchShebangs ulib/install-ulib.sh
     cd ulib
   '';
