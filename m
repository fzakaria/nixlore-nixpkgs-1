From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Enable menhir override
Date: Fri, 02 Aug 2024 11:34:45 +0000
Message-ID: <331749.patch.e1736e0adaf1@nixpkgs.nixlore.dev>
In-Reply-To: <331749@nixpkgs.nixlore.dev>
References: <331749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331749/commits/e1736e0adaf14757227ada7f1c5ec6148b48ba93
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/menhir/lib.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/ocaml-modules/menhir/lib.nix b/pkgs/development/ocaml-modules/menhir/lib.nix
index a694c7a54c3c..a10a1e027733 100644
--- a/pkgs/development/ocaml-modules/menhir/lib.nix
+++ b/pkgs/development/ocaml-modules/menhir/lib.nix
@@ -1,17 +1,16 @@
-{ lib, fetchFromGitLab, buildDunePackage }:
+{ lib, buildDunePackage, coqPackages, version ? "20231231" }:
 
+let fetched = coqPackages.metaFetch ({
+    release."20231231".sha256 = "sha256-veB0ORHp6jdRwCyDDAfc7a7ov8sOeHUmiELdOFf/QYk=";
+    releaseRev = v: "v${v}";
+    location = { domain = "gitlab.inria.fr"; owner = "fpottier"; repo = "menhir"; };
+  }) version;
+in
 buildDunePackage rec {
   pname = "menhirLib";
-  version = "20231231";
-  minimalOCamlVersion = "4.03";
+  inherit (fetched) version src;
 
-  src = fetchFromGitLab {
-    domain = "gitlab.inria.fr";
-    owner = "fpottier";
-    repo = "menhir";
-    rev = version;
-    hash = "sha256-veB0ORHp6jdRwCyDDAfc7a7ov8sOeHUmiELdOFf/QYk=";
-  };
+  minimalOCamlVersion = "4.03";
 
   meta = with lib; {
     homepage = "http://pauillac.inria.fr/~fpottier/menhir/";
