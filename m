From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/34] dune-release: use `gitSetupHook`
Date: Tue, 13 May 2025 06:13:32 +0000
Message-ID: <406679.patch.d98107dc3567@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/d98107dc35671cee4215723f92c30f0df1761be3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/dune-release/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/dune-release/default.nix b/pkgs/development/tools/ocaml/dune-release/default.nix
index 7fe150f5a1f6..2f5363e7b237 100644
--- a/pkgs/development/tools/ocaml/dune-release/default.nix
+++ b/pkgs/development/tools/ocaml/dune-release/default.nix
@@ -12,6 +12,7 @@
   logs,
   fpath,
   odoc,
+  gitSetupHook,
   opam-format,
   opam-core,
   opam-state,
@@ -69,6 +70,7 @@ buildDunePackage rec {
   nativeCheckInputs = [
     odoc
     gitMinimal
+    gitSetupHook
   ];
   checkInputs = [ alcotest ] ++ runtimeInputs;
   doCheck = true;
@@ -81,8 +83,6 @@ buildDunePackage rec {
 
   preCheck = ''
     export HOME=$TMPDIR
-    git config --global user.email "nix-builder@nixos.org"
-    git config --global user.name "Nix Builder"
 
     # it fails when it tries to reference "./make_check_deterministic.exe"
     rm -r tests/bin/check
