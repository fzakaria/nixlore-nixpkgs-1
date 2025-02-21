From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.camlimages:_5.0.4_=E2=86=92_5.0.5?=
Date: Fri, 21 Feb 2025 09:57:00 +0000
Message-ID: <383877.patch.507f7e455c37@nixpkgs.nixlore.dev>
In-Reply-To: <383877@nixpkgs.nixlore.dev>
References: <383877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383877/commits/507f7e455c3796312362cc255b8a87975c35d620
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/glsurf/default.nix           |  7 +++-
 .../ocaml-modules/camlimages/camlimages.patch | 38 +++----------------
 .../ocaml-modules/camlimages/default.nix      |  6 +--
 pkgs/tools/audio/liquidsoap/full.nix          |  3 ++
 4 files changed, 17 insertions(+), 37 deletions(-)

diff --git a/pkgs/applications/science/math/glsurf/default.nix b/pkgs/applications/science/math/glsurf/default.nix
index bcf782e19636..f2cb98c5963f 100644
--- a/pkgs/applications/science/math/glsurf/default.nix
+++ b/pkgs/applications/science/math/glsurf/default.nix
@@ -50,13 +50,16 @@ stdenv.mkDerivation rec {
     ]);
 
   postPatch = ''
-    for f in callbacks*/Makefile src/Makefile; do
-      substituteInPlace "$f" --replace "+camlp4" \
+    for f in callbacks*/Makefile; do
+      substituteInPlace "$f" --replace-warn "+camlp4" \
         "${ocamlPackages.camlp4}/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib/camlp4"
     done
 
     # Fatal error: exception Sys_error("Mutex.unlock: Operation not permitted")
     sed -i "/gl_started/d" src/draw.ml* src/main.ml
+
+    # Compatibility with camlimages ≥ 5.0.5
+    substituteInPlace src/Makefile --replace-warn camlimages.all_formats camlimages.core
   '';
 
   installPhase = ''
diff --git a/pkgs/development/ocaml-modules/camlimages/camlimages.patch b/pkgs/development/ocaml-modules/camlimages/camlimages.patch
index eeeaa723c206..0bf68b81128c 100644
--- a/pkgs/development/ocaml-modules/camlimages/camlimages.patch
+++ b/pkgs/development/ocaml-modules/camlimages/camlimages.patch
@@ -1,5 +1,5 @@
 diff --git a/config/xConfigurator.ml b/config/xConfigurator.ml
-index 268df4a..73e1850 100644
+index 766a35c..1d1aff5 100644
 --- a/config/xConfigurator.ml
 +++ b/config/xConfigurator.ml
 @@ -8,7 +8,7 @@ let (!%) fmt = Printf.sprintf fmt
@@ -30,8 +30,8 @@ index 268df4a..73e1850 100644
    let find_program prog =
      let prog = prog ^ exe in
 @@ -45,13 +45,13 @@ module Configurator = struct
-     | s -> 
-         (* findlib 1.7.3 installs META file for graphics 
+     | s ->
+         (* findlib 1.7.3 installs META file for graphics
             even when there is no graphics library installed. *)
 -        let dest = Caml.Filename.temp_file "test" ".cma" in
 -        let res = match Caml.Sys.command & !% "ocamlfind ocamlc -package %s -o %s -linkpkg" n dest with
@@ -72,32 +72,6 @@ index 268df4a..73e1850 100644
 -    let fcalls = Caml.List.map (!% "  ( (void(*)()) (%s) )();") fnames in
 +    let includes = Stdlib.List.map (!% "#include <%s>") headers in
 +    let fcalls = Stdlib.List.map (!% "  ( (void(*)()) (%s) )();") fnames in
-     let code = 
-       String.concat ~sep:"\n" 
-       & includes 
-diff --git a/core/images.ml b/core/images.ml
-index 563ab7e..a53a6a4 100644
---- a/core/images.ml
-+++ b/core/images.ml
-@@ -102,7 +102,7 @@ let get_extension s =
-   | _ -> s, ""
- 
- let guess_extension s =
--  let s = String.lowercase s in
-+  let s = String.lowercase_ascii s in
-   match s with
-   | "gif" -> Gif
-   | "bmp" -> Bmp
-diff --git a/core/units.ml b/core/units.ml
-index 634bc9c..ddd6eae 100644
---- a/core/units.ml
-+++ b/core/units.ml
-@@ -30,7 +30,7 @@ let parse_length s = (* return in pt *)
-     let digit,unit =
-       if l > 2 then String.sub s 0 2, String.sub s (l-2) 2 else "", "" in
-     try
--      (List.assoc (String.lowercase unit) units) *. float_of_string digit
-+      (List.assoc (String.lowercase_ascii unit) units) *. float_of_string digit
-     with
-     | Not_found -> (* think it is in "pt" *)
-       float_of_string s in
+     let code =
+       String.concat ~sep:"\n"
+       & includes
diff --git a/pkgs/development/ocaml-modules/camlimages/default.nix b/pkgs/development/ocaml-modules/camlimages/default.nix
index e4fff7be0fef..e107272a4eb4 100644
--- a/pkgs/development/ocaml-modules/camlimages/default.nix
+++ b/pkgs/development/ocaml-modules/camlimages/default.nix
@@ -12,7 +12,7 @@
 
 buildDunePackage rec {
   pname = "camlimages";
-  version = "5.0.4";
+  version = "5.0.5";
 
   minimalOCamlVersion = "4.07";
 
@@ -20,10 +20,10 @@ buildDunePackage rec {
     owner = "camlspotter";
     repo = pname;
     rev = version;
-    sha256 = "1m2c76ghisg73dikz2ifdkrbkgiwa0hcmp21f2fm2rkbf02rq3f4";
+    hash = "sha256-/Dkj8IBVPjGCJCXrLOuJtuaa+nD/a9e8/N+TN9ukw4k=";
   };
 
-  # stdio v0.17 compatibility; also replaces `String.lowercase` with `String.lowercase_ascii`
+  # stdio v0.17 compatibility
   patches = [ ./camlimages.patch ];
 
   nativeBuildInputs = [ cppo ];
diff --git a/pkgs/tools/audio/liquidsoap/full.nix b/pkgs/tools/audio/liquidsoap/full.nix
index 5e9acac36a6f..a9417c111d48 100644
--- a/pkgs/tools/audio/liquidsoap/full.nix
+++ b/pkgs/tools/audio/liquidsoap/full.nix
@@ -48,6 +48,9 @@ stdenv.mkDerivation {
   postPatch = ''
     substituteInPlace src/lang/dune \
       --replace-warn "(run git rev-parse --short HEAD)" "(run echo -n nixpkgs)"
+    # Compatibility with camlimages 5.0.5
+    substituteInPlace src/core/dune \
+      --replace-warn camlimages.all_formats camlimages.core
   '';
 
   dontConfigure = true;
