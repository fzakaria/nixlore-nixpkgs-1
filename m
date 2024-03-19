From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/67] Avoid top-level `with ...;` in pkgs/development/tools/ocaml/ocaml-top/default.nix
Date: Tue, 19 Mar 2024 23:08:08 +0000
Message-ID: <297289.patch.e8c71b502c37@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/e8c71b502c37ff073caa6af953c038be9360e7c3
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/ocaml-top/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ocaml/ocaml-top/default.nix b/pkgs/development/tools/ocaml/ocaml-top/default.nix
index b5c506ad9b82..3154a5cedae0 100644
--- a/pkgs/development/tools/ocaml/ocaml-top/default.nix
+++ b/pkgs/development/tools/ocaml/ocaml-top/default.nix
@@ -1,6 +1,11 @@
 { lib, fetchFromGitHub, ocamlPackages }:
 
-with ocamlPackages; buildDunePackage rec {
+let
+  inherit (lib) licenses maintainers;
+  inherit (ocamlPackages) buildDunePackage lablgtk3-sourceview3 ocp-index;
+in
+
+buildDunePackage rec {
   pname = "ocaml-top";
   version = "1.2.0";
 
@@ -15,9 +20,9 @@ with ocamlPackages; buildDunePackage rec {
 
   meta = {
     homepage = "https://www.typerex.org/ocaml-top.html";
-    license = lib.licenses.gpl3;
+    license = licenses.gpl3;
     description = "A simple cross-platform OCaml code editor built for top-level evaluation";
     mainProgram = "ocaml-top";
-    maintainers = with lib.maintainers; [ vbgl ];
+    maintainers = with maintainers; [ vbgl ];
   };
 }
