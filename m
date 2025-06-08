From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.dum: 1.0.1 -> 1.0.3 Changelog: https://github.com/mjambon/dum/releases/tag/1.0.3 Diff: https://github.com/mjambon/dum/compare/v1.0.1...1.0.3
Date: Sun, 08 Jun 2025 04:46:16 +0000
Message-ID: <414913.patch.e70a8fd8ea44@nixpkgs.nixlore.dev>
In-Reply-To: <414913@nixpkgs.nixlore.dev>
References: <414913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414913/commits/e70a8fd8ea4496070a7efc34840d9e409387dfb2
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/dum/default.nix | 28 ++++++-------------
 1 file changed, 8 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/ocaml-modules/dum/default.nix b/pkgs/development/ocaml-modules/dum/default.nix
index fa41fe11f7c7..8c2a9f2567ab 100644
--- a/pkgs/development/ocaml-modules/dum/default.nix
+++ b/pkgs/development/ocaml-modules/dum/default.nix
@@ -1,21 +1,17 @@
 {
   lib,
-  stdenv,
-  fetchFromGitHub,
-  ocaml,
-  findlib,
   easy-format,
+  buildDunePackage,
+  fetchurl,
 }:
 
-stdenv.mkDerivation rec {
-  pname = "ocaml${ocaml.version}-dum";
-  version = "1.0.1";
+buildDunePackage rec {
+  pname = "dum";
+  version = "1.0.3";
 
-  src = fetchFromGitHub {
-    owner = "mjambon";
-    repo = "dum";
-    rev = "v${version}";
-    sha256 = "0yrxl97szjc0s2ghngs346x3y0xszx2chidgzxk93frjjpsr1mlr";
+  src = fetchurl {
+    url = "https://github.com/mjambon/dum/releases/download/${version}/dum-${version}.tbz";
+    hash = "sha256-ZFojUD/IoxVTDfGyh2wveFsSz4D19pKkHrNuU+LFJlE=";
   };
 
   postPatch = ''
@@ -24,16 +20,8 @@ stdenv.mkDerivation rec {
     --replace "Obj.final_tag" "Obj.custom_tag"
   '';
 
-  nativeBuildInputs = [
-    ocaml
-    findlib
-  ];
   propagatedBuildInputs = [ easy-format ];
 
-  strictDeps = true;
-
-  createFindlibDestdir = true;
-
   meta = with lib; {
     homepage = "https://github.com/mjambon/dum";
     description = "Inspect the runtime representation of arbitrary OCaml values";
