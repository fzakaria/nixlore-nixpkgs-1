From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.tar: 2.6.0 -> 3.3.0
Date: Fri, 23 May 2025 15:41:11 +0000
Message-ID: <410204.patch.1ead87b18991@nixpkgs.nixlore.dev>
In-Reply-To: <410204@nixpkgs.nixlore.dev>
References: <410204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410204/commits/1ead87b18991df6b404b5b7edc1d5355981dc3ba
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

comby: mark as broken
---
 pkgs/development/ocaml-modules/tar/default.nix | 6 ++----
 pkgs/development/ocaml-modules/tar/unix.nix    | 2 --
 pkgs/development/tools/comby/default.nix       | 1 +
 3 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/tar/default.nix b/pkgs/development/ocaml-modules/tar/default.nix
index 0a5bda3881c4..712579e067f4 100644
--- a/pkgs/development/ocaml-modules/tar/default.nix
+++ b/pkgs/development/ocaml-modules/tar/default.nix
@@ -3,23 +3,21 @@
   fetchurl,
   buildDunePackage,
   camlp-streams,
-  cstruct,
   decompress,
 }:
 
 buildDunePackage rec {
   pname = "tar";
-  version = "2.6.0";
+  version = "3.3.0";
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-tar/releases/download/v${version}/tar-${version}.tbz";
-    hash = "sha256-yv8MtwRjQ+K/9/wPkhfk4xI1VV5MSIn7GUeSmFtvse4=";
+    hash = "sha256-89aw1nf9QP0euAvMxgu2EyIDWL5Y9mxfqL8CV/Pl65Y=";
   };
 
   minimalOCamlVersion = "4.08";
 
   propagatedBuildInputs = [
     camlp-streams
-    cstruct
     decompress
   ];
 
diff --git a/pkgs/development/ocaml-modules/tar/unix.nix b/pkgs/development/ocaml-modules/tar/unix.nix
index 79f1950fefa0..c109b0e7a177 100644
--- a/pkgs/development/ocaml-modules/tar/unix.nix
+++ b/pkgs/development/ocaml-modules/tar/unix.nix
@@ -1,7 +1,6 @@
 {
   buildDunePackage,
   tar,
-  cstruct-lwt,
   lwt,
   git,
 }:
@@ -12,7 +11,6 @@ buildDunePackage {
 
   propagatedBuildInputs = [
     tar
-    cstruct-lwt
     lwt
   ];
 
diff --git a/pkgs/development/tools/comby/default.nix b/pkgs/development/tools/comby/default.nix
index ad072ca9ce3f..e55d66009ed5 100644
--- a/pkgs/development/tools/comby/default.nix
+++ b/pkgs/development/tools/comby/default.nix
@@ -57,6 +57,7 @@ let
         mainProgram = "comby";
         license = lib.licenses.asl20;
         homepage = "https://comby.dev";
+        broken = true; # Not compatible with ocamlPackages.tar ≥ 3
       };
     };
 
