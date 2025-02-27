From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_jasmin-compiler:_2024.07.2_=E2=86=92_2024.07.3?=
Date: Thu, 27 Feb 2025 09:52:31 +0000
Message-ID: <385512.patch.fe27e8fe6795@nixpkgs.nixlore.dev>
In-Reply-To: <385512@nixpkgs.nixlore.dev>
References: <385512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385512/commits/fe27e8fe67955ba48847af7cf41fc0854223f6a5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit afb21d2e6291c906a527b84cd98418251d04ff94)
---
 pkgs/by-name/ja/jasmin-compiler/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ja/jasmin-compiler/package.nix b/pkgs/by-name/ja/jasmin-compiler/package.nix
index 8f65129f3cbe..53700ac974cb 100644
--- a/pkgs/by-name/ja/jasmin-compiler/package.nix
+++ b/pkgs/by-name/ja/jasmin-compiler/package.nix
@@ -9,15 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "jasmin-compiler";
-  version = "2024.07.2";
+  version = "2024.07.3";
 
   src = fetchurl {
     url = "https://github.com/jasmin-lang/jasmin/releases/download/v${version}/jasmin-compiler-v${version}.tar.bz2";
-    hash = "sha256-I8z5/Ggj5GSyvD7b9YYMh3My4vXAYVcP53BCFwCNxwQ=";
+    hash = "sha256-z5J4zxnsykNWXeAfS0GhU4oK0GJFa5qca9HhgzWx/34=";
   };
 
-  sourceRoot = "jasmin-compiler-v${version}/compiler";
-
   nativeBuildInputs = with ocamlPackages; [
     ocaml
     findlib
@@ -52,10 +50,12 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     runHook preInstall
+    pushd compiler
     dune build @install
     dune install --prefix=$bin --libdir=$out/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib
+    popd
     mkdir -p $lib/lib/jasmin/easycrypt
-    cp ../eclib/*.ec $lib/lib/jasmin/easycrypt
+    cp eclib/*.ec $lib/lib/jasmin/easycrypt
     runHook postInstall
   '';
 
