From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.pp:_1.2.0_=E2=86=92_2.0.0?=
Date: Thu, 10 Oct 2024 19:21:21 +0000
Message-ID: <347788.patch.627472d48925@nixpkgs.nixlore.dev>
In-Reply-To: <347788@nixpkgs.nixlore.dev>
References: <347788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347788/commits/627472d48925ba6ab181e64ee6ef225521f38a78
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix |  4 ++--
 pkgs/development/ocaml-modules/pp/default.nix    | 15 +++++++++++----
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix b/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix
index b22561666b34..9787c67bbd7c 100644
--- a/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix
+++ b/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix
@@ -85,7 +85,7 @@ buildDunePackage rec {
         stdune
       ]
     else if lib.versionAtLeast version "1.7.0" then
-      [ pp re ppx_yojson_conv_lib octavius dune-build-info omd cmdliner ocamlformat-rpc-lib ]
+      [ re octavius dune-build-info omd cmdliner ocamlformat-rpc-lib ]
     else
       [
         ppx_yojson_conv_lib
@@ -113,7 +113,7 @@ buildDunePackage rec {
     ] else if lib.versionAtLeast version "1.7.0" then [
       csexp
       jsonrpc
-      pp
+      (pp.override { version = "1.2.0"; })
       ppx_yojson_conv_lib
       result
       uutf
diff --git a/pkgs/development/ocaml-modules/pp/default.nix b/pkgs/development/ocaml-modules/pp/default.nix
index 19f446ad85d5..5851c758cf31 100644
--- a/pkgs/development/ocaml-modules/pp/default.nix
+++ b/pkgs/development/ocaml-modules/pp/default.nix
@@ -1,16 +1,23 @@
-{ buildDunePackage, fetchurl, ppx_expect, lib }:
+{ lib
+, buildDunePackage
+, fetchurl
+, ppx_expect
+, version ? "2.0.0"
+}:
 
 buildDunePackage rec {
   pname = "pp";
-  version = "1.2.0";
+  inherit version;
 
   src = fetchurl {
     url =
       "https://github.com/ocaml-dune/pp/releases/download/${version}/pp-${version}.tbz";
-    hash = "sha256-pegiVzxVr7Qtsp7FbqzR8qzY9lzy3yh44pHeN0zmkJw=";
+    hash = {
+      "2.0.0" = "sha256-hlE1FRiwkrSi3vTggXHCdhUvkvtqhKixm2uSnM20RBk=";
+      "1.2.0" = "sha256-pegiVzxVr7Qtsp7FbqzR8qzY9lzy3yh44pHeN0zmkJw=";
+    }."${version}";
   };
 
-  duneVersion = "3";
   minimalOCamlVersion = "4.08";
 
   checkInputs = [ ppx_expect ];
