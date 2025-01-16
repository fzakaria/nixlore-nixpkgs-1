From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coqPackages.stdlib: keep compiling with master
Date: Thu, 16 Jan 2025 13:02:49 +0000
Message-ID: <374298.patch.3b16ea3f9c7c@nixpkgs.nixlore.dev>
In-Reply-To: <374298@nixpkgs.nixlore.dev>
References: <374298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374298/commits/3b16ea3f9c7c1d6e2a326a6681c117e52e976b41
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/stdlib/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/coq-modules/stdlib/default.nix b/pkgs/development/coq-modules/stdlib/default.nix
index e75d62a0ce34..a443daef68f1 100644
--- a/pkgs/development/coq-modules/stdlib/default.nix
+++ b/pkgs/development/coq-modules/stdlib/default.nix
@@ -7,7 +7,7 @@
 (mkCoqDerivation {
 
   pname = "stdlib";
-  repo = "coq";
+  repo = "stdlib";
   owner = "coq";
   opam-name = "coq-stdlib";
 
@@ -30,16 +30,15 @@
   useDune = true;
 
   configurePhase = ''
-    patchShebangs stdlib/dev/with-rocq-wrap.sh
-  ''; # don't run Coq's configure
+    patchShebangs dev/with-rocq-wrap.sh
+  '';
 
   buildPhase = ''
-    cd stdlib
-    dev/with-rocq-wrap.sh dune build -p coq-stdlib @install ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
+    dev/with-rocq-wrap.sh dune build -p rocq-stdlib,coq-stdlib @install ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
   '';
 
   installPhase = ''
-    dev/with-rocq-wrap.sh dune install --root . coq-stdlib --prefix=$out --libdir $OCAMLFIND_DESTDIR
+    dev/with-rocq-wrap.sh dune install --root . rocq-stdlib coq-stdlib --prefix=$out --libdir $OCAMLFIND_DESTDIR
     mkdir $out/lib/coq/
     mv $OCAMLFIND_DESTDIR/coq $out/lib/coq/${coq.coq-version}
   '';
