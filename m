From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/34] dune-release: use `makeBinaryWrapper`
Date: Tue, 13 May 2025 06:13:35 +0000
Message-ID: <406679.patch.4eb6bdd40a93@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/4eb6bdd40a93fdecb43093c1345d0ef0f570af4b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/dune-release/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/dune-release/default.nix b/pkgs/development/tools/ocaml/dune-release/default.nix
index e69216c44605..266757de7d5a 100644
--- a/pkgs/development/tools/ocaml/dune-release/default.nix
+++ b/pkgs/development/tools/ocaml/dune-release/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildDunePackage,
   fetchurl,
-  makeWrapper,
+  makeBinaryWrapper,
   curly,
   fmt,
   bos,
@@ -50,7 +50,7 @@ buildDunePackage rec {
     hash = "sha256-bhDf/zb6mnSB53ibb1yb8Yf1TTmVEu8rb8KUnJieCnY=";
   };
 
-  nativeBuildInputs = [ makeWrapper ] ++ runtimeInputs;
+  nativeBuildInputs = [ makeBinaryWrapper ] ++ runtimeInputs;
   buildInputs = [
     curly
     fmt
