From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ocamlpackages.ppx_deriving: propagate ppxlib dependency
Date: Wed, 21 Feb 2024 11:39:46 +0000
Message-ID: <290412.patch.f9e060b025e8@nixpkgs.nixlore.dev>
In-Reply-To: <290412@nixpkgs.nixlore.dev>
References: <290412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290412/commits/f9e060b025e812606860a338b51d8e8ba621c82f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ppx_deriving/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ppx_deriving/default.nix b/pkgs/development/ocaml-modules/ppx_deriving/default.nix
index 314f52f40fc0..cb02eb9631dc 100644
--- a/pkgs/development/ocaml-modules/ppx_deriving/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_deriving/default.nix
@@ -37,9 +37,10 @@ buildDunePackage rec {
   strictDeps = true;
 
   nativeBuildInputs = [ cppo ];
-  buildInputs = [ findlib ppxlib ];
+  buildInputs = [ findlib ];
   propagatedBuildInputs =
     lib.optional (lib.versionOlder version "5.2") ocaml-migrate-parsetree ++ [
+    ppxlib
     ppx_derivers
     result
   ];
