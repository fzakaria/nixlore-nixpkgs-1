From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_05/10]_ocamlPackages.eliom:_disable_for_OCaml_=E2=89=A5_?= =?utf-8?q?5.3?=
Date: Wed, 09 Apr 2025 20:37:12 +0000
Message-ID: <397478.patch.68f3ac366e7c@nixpkgs.nixlore.dev>
In-Reply-To: <397478@nixpkgs.nixlore.dev>
References: <397478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397478/commits/68f3ac366e7ce8419238483c7d3e3b73b0b5f9d9
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/eliom/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ocaml-modules/eliom/default.nix b/pkgs/development/ocaml-modules/eliom/default.nix
index 0e6e19250d1b..76a901d59a97 100644
--- a/pkgs/development/ocaml-modules/eliom/default.nix
+++ b/pkgs/development/ocaml-modules/eliom/default.nix
@@ -1,6 +1,7 @@
 {
   buildDunePackage,
   lib,
+  ocaml,
   fetchFromGitHub,
   which,
   ocsigen_server,
@@ -16,6 +17,9 @@
   ocsipersist,
 }:
 
+lib.throwIf (lib.versionAtLeast ocaml.version "5.3")
+  "eliom is not available for OCaml ${ocaml.version}"
+
 buildDunePackage rec {
   pname = "eliom";
   version = "11.1.1";
