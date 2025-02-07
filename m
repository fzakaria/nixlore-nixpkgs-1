From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.vg:_0.9.4_=E2=86=92_0.9.5?=
Date: Fri, 07 Feb 2025 06:09:17 +0000
Message-ID: <380006.patch.fb0848dda6c1@nixpkgs.nixlore.dev>
In-Reply-To: <380006@nixpkgs.nixlore.dev>
References: <380006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380006/commits/fb0848dda6c18a226ac42b1a1e192bfa1c9a920c
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/vg/default.nix | 21 +++++++------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/ocaml-modules/vg/default.nix b/pkgs/development/ocaml-modules/vg/default.nix
index 2fb3c2857816..8efb022958c4 100644
--- a/pkgs/development/ocaml-modules/vg/default.nix
+++ b/pkgs/development/ocaml-modules/vg/default.nix
@@ -9,23 +9,21 @@
   uchar,
   result,
   gg,
-  uutf,
   otfm,
-  js_of_ocaml,
-  js_of_ocaml-ppx,
-  pdfBackend ? true, # depends on uutf and otfm
-  htmlcBackend ? true, # depends on js_of_ocaml
+  brr,
+  pdfBackend ? true, # depends on otfm
+  htmlcBackend ? true, # depends on brr
 }:
 
 let
   inherit (lib) optionals versionOlder;
 
   pname = "vg";
-  version = "0.9.4";
+  version = "0.9.5";
   webpage = "https://erratique.ch/software/${pname}";
 in
 
-if versionOlder ocaml.version "4.03" then
+if versionOlder ocaml.version "4.14" then
   throw "vg is not available for OCaml ${ocaml.version}"
 else
 
@@ -35,7 +33,7 @@ else
 
     src = fetchurl {
       url = "${webpage}/releases/${pname}-${version}.tbz";
-      sha256 = "181sz6l5xrj5jvwg4m2yqsjzwp2s5h8v0mwhjcwbam90kdfx2nak";
+      hash = "sha256-qcTtvIfSUwzpUZDspL+54UTNvWY6u3BTvfGWF6c0Jvw=";
     };
 
     nativeBuildInputs = [
@@ -52,21 +50,18 @@ else
         gg
       ]
       ++ optionals pdfBackend [
-        uutf
         otfm
       ]
       ++ optionals htmlcBackend [
-        js_of_ocaml
-        js_of_ocaml-ppx
+        brr
       ];
 
     strictDeps = true;
 
     buildPhase =
       topkg.buildPhase
-      + " --with-uutf ${lib.boolToString pdfBackend}"
       + " --with-otfm ${lib.boolToString pdfBackend}"
-      + " --with-js_of_ocaml ${lib.boolToString htmlcBackend}"
+      + " --with-brr ${lib.boolToString htmlcBackend}"
       + " --with-cairo2 false";
 
     inherit (topkg) installPhase;
