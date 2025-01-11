From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.lablgtk: unpin gnumake42
Date: Sat, 11 Jan 2025 00:50:04 +0000
Message-ID: <372804.patch.69e14e43b5a6@nixpkgs.nixlore.dev>
In-Reply-To: <372804@nixpkgs.nixlore.dev>
References: <372804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372804/commits/69e14e43b5a6afceaa75dce9d24407ba3ca35d77
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lablgtk/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lablgtk/default.nix b/pkgs/development/ocaml-modules/lablgtk/default.nix
index 7d2a3601b4a5..7f0bd839cd2a 100644
--- a/pkgs/development/ocaml-modules/lablgtk/default.nix
+++ b/pkgs/development/ocaml-modules/lablgtk/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchFromGitHub,
+  fetchpatch,
   ocaml,
   findlib,
   pkg-config,
@@ -10,7 +11,6 @@
   libgnomecanvas,
   gtksourceview,
   camlp-streams,
-  gnumake42,
 }:
 
 let
@@ -51,12 +51,18 @@ stdenv.mkDerivation {
   pname = "ocaml${ocaml.version}-lablgtk";
   inherit (param) version src env;
 
-  # gnumake42: https://github.com/garrigue/lablgtk/issues/162
+  # https://github.com/garrigue/lablgtk/issues/162
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/garrigue/lablgtk/commit/c9717249954d1713815d435c84f9953a685af4be.patch";
+      hash = "sha256-jxmcAIIpdee7sPKfeLAijBnwgKDTjXuiWlh6c9rs+18=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     ocaml
     findlib
-    gnumake42
   ];
   buildInputs = [
     gtk2
