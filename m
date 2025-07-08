From: "zapashcanon" <leo@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] update smtml and owi, remove unneeded deps for owi
Date: Tue, 08 Jul 2025 14:19:53 +0000
Message-ID: <423496.patch.8a50f80168ba@nixpkgs.nixlore.dev>
In-Reply-To: <423496@nixpkgs.nixlore.dev>
References: <423496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423496/commits/8a50f80168bad2296099a1abf30b1d699d630571
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owi/package.nix                  | 11 ++++-------
 pkgs/development/ocaml-modules/smtml/default.nix |  2 +-
 2 files changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ow/owi/package.nix b/pkgs/by-name/ow/owi/package.nix
index 65d1729540ef..89d4043abada 100644
--- a/pkgs/by-name/ow/owi/package.nix
+++ b/pkgs/by-name/ow/owi/package.nix
@@ -10,16 +10,16 @@
 }:
 
 let
-  ocamlPackages = ocaml-ng.ocamlPackages_5_1;
+  ocamlPackages = ocaml-ng.ocamlPackages_5_2;
 in
 ocamlPackages.buildDunePackage rec {
   pname = "owi";
-  version = "0.2-unstable-2025-05-05";
+  version = "0.2-unstable-2025-07-08";
 
   src = fetchFromGitHub {
     owner = "ocamlpro";
     repo = "owi";
-    rev = "e4c2e85f1364714a77a925ec29321cf9b8fe90f4";
+    rev = "bcd7d362ed165c542deb2d49da1d45296aa03277";
     fetchSubmodules = true;
     hash = "sha256-ewaAkSyxtiiE8WcHusOyZDesqI61kCEN3pMb99R7Dkw=";
   };
@@ -32,9 +32,9 @@ ocamlPackages.buildDunePackage rec {
     llvmPackages.clang-unwrapped
     # lld + llc isn't included in unwrapped, so we pull it in here
     llvmPackages.bintools-unwrapped
+    makeWrapper
     rustc
     zig
-    makeWrapper
   ];
 
   buildInputs = with ocamlPackages; [
@@ -46,14 +46,11 @@ ocamlPackages.buildDunePackage rec {
     dune-site
     hc
     integers
-    menhir
     menhirLib
     ocaml_intrinsics
     patricia-tree
     prelude
     processor
-    pyml
-    re2
     scfg
     sedlex
     smtml
diff --git a/pkgs/development/ocaml-modules/smtml/default.nix b/pkgs/development/ocaml-modules/smtml/default.nix
index d68add0058e4..0669c114e7d2 100644
--- a/pkgs/development/ocaml-modules/smtml/default.nix
+++ b/pkgs/development/ocaml-modules/smtml/default.nix
@@ -25,7 +25,7 @@
 
 buildDunePackage rec {
   pname = "smtml";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "formalsec";
