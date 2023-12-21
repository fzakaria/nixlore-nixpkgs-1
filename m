From: "someplaceguy" <someplaceguy@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fstar: add symlink to ocaml lib
Date: Thu, 21 Dec 2023 20:12:37 +0000
Message-ID: <275889.patch.3a6cc7320acb@nixpkgs.nixlore.dev>
In-Reply-To: <275889@nixpkgs.nixlore.dev>
References: <275889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275889/commits/3a6cc7320acb53e33c40951791cdff0e18aa5cf9
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix adds the library to OCAMLPATH automatically if the library is
installed in its standard Nix location.

This allows building F* programs extracted to OCaml more easily.
The library has been renamed to `fstar.lib`, though.

Some libraries need to be propagated as they are needed when
building a program that depends on `fstar.lib`.

Fixes #275866
---
 pkgs/development/compilers/fstar/default.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/fstar/default.nix b/pkgs/development/compilers/fstar/default.nix
index 8bb3366655c7..0c638e245eea 100644
--- a/pkgs/development/compilers/fstar/default.nix
+++ b/pkgs/development/compilers/fstar/default.nix
@@ -27,19 +27,22 @@ stdenv.mkDerivation rec {
   ]);
 
   buildInputs = with ocamlPackages; [
-    batteries
-    zarith
-    stdint
-    yojson
     fileutils
     memtrace
+  ];
+
+  propagatedBuildInputs = with ocamlPackages; [
+    batteries
     menhirLib
     pprint
-    sedlex
-    ppxlib
     ppx_deriving
     ppx_deriving_yojson
+    ppxlib
     process
+    sedlex
+    stdint
+    yojson
+    zarith
   ];
 
   makeFlags = [ "PREFIX=$(out)" ];
@@ -51,7 +54,8 @@ stdenv.mkDerivation rec {
   '';
 
   preInstall = ''
-    mkdir -p $out/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib/fstarlib
+    mkdir -p $out/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib
+    ln -s $out/lib/fstar $out/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib/fstar
   '';
   postInstall = ''
     # Remove build artifacts
