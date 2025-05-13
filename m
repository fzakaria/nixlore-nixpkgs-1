From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.ocamlgraph:_2.1.0_=E2=86=92_2.2.0?=
Date: Tue, 13 May 2025 19:22:56 +0000
Message-ID: <406830.patch.d886930519dc@nixpkgs.nixlore.dev>
In-Reply-To: <406830@nixpkgs.nixlore.dev>
References: <406830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406830/commits/d886930519dc59619fbafbddcf94b61b9c4c79dc
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocamlgraph/default.nix | 11 +++--------
 pkgs/development/ocaml-modules/ocamlgraph/gtk.nix     |  3 ---
 2 files changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocamlgraph/default.nix b/pkgs/development/ocaml-modules/ocamlgraph/default.nix
index a6c54e876c95..580b6894febb 100644
--- a/pkgs/development/ocaml-modules/ocamlgraph/default.nix
+++ b/pkgs/development/ocaml-modules/ocamlgraph/default.nix
@@ -2,28 +2,23 @@
   lib,
   fetchurl,
   buildDunePackage,
-  stdlib-shims,
 }:
 
 buildDunePackage rec {
   pname = "ocamlgraph";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchurl {
     url = "https://github.com/backtracking/ocamlgraph/releases/download/${version}/ocamlgraph-${version}.tbz";
-    hash = "sha256-D5YsNvklPfI5OVWvQbB0tqQmsvkqne95WyAFtX0wLWU=";
+    hash = "sha256-sJViEIY8wk9IAgO6PC7wbfrlV5U2oFdENk595YgisjA=";
   };
 
   minimalOCamlVersion = "4.08";
 
-  propagatedBuildInputs = [
-    stdlib-shims
-  ];
-
   meta = with lib; {
     homepage = "https://github.com/backtracking/ocamlgraph";
     description = "Graph library for OCaml";
-    license = licenses.gpl2Oss;
+    license = licenses.lgpl21Only;
     maintainers = [ ];
   };
 }
diff --git a/pkgs/development/ocaml-modules/ocamlgraph/gtk.nix b/pkgs/development/ocaml-modules/ocamlgraph/gtk.nix
index 6405315fc955..715957640205 100644
--- a/pkgs/development/ocaml-modules/ocamlgraph/gtk.nix
+++ b/pkgs/development/ocaml-modules/ocamlgraph/gtk.nix
@@ -2,8 +2,6 @@
   buildDunePackage,
   lablgtk,
   ocamlgraph,
-  stdlib-shims,
-  ...
 }:
 
 buildDunePackage {
@@ -13,6 +11,5 @@ buildDunePackage {
   propagatedBuildInputs = [
     lablgtk
     ocamlgraph
-    stdlib-shims
   ];
 }
