From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/34] dune-release: use `writableTmpDirAsHomeHook`
Date: Tue, 13 May 2025 06:13:36 +0000
Message-ID: <406679.patch.031eeb254a8e@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/031eeb254a8eb654bd80169fad7571c9023b70d4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/dune-release/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/dune-release/default.nix b/pkgs/development/tools/ocaml/dune-release/default.nix
index 266757de7d5a..2b397b55e6ba 100644
--- a/pkgs/development/tools/ocaml/dune-release/default.nix
+++ b/pkgs/development/tools/ocaml/dune-release/default.nix
@@ -13,6 +13,7 @@
   fpath,
   odoc,
   gitSetupHook,
+  writableTmpDirAsHomeHook,
   opam-format,
   opam-core,
   opam-state,
@@ -71,6 +72,7 @@ buildDunePackage rec {
     odoc
     gitMinimal
     gitSetupHook
+    writableTmpDirAsHomeHook
   ];
   checkInputs = [ alcotest ] ++ runtimeInputs;
   doCheck = true;
@@ -82,8 +84,6 @@ buildDunePackage rec {
   '';
 
   preCheck = ''
-    export HOME=$TMPDIR
-
     # it fails when it tries to reference "./make_check_deterministic.exe"
     rm -r tests/bin/check
   '';
