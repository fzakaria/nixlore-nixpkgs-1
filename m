From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ocamlPackages.camlimages: 5.0.4 -> 5.0.5-unstable-2024-11-23, support more formats
Date: Mon, 20 Jan 2025 21:47:41 +0000
Message-ID: <375385.patch.4cc9bd1b02c1@nixpkgs.nixlore.dev>
In-Reply-To: <375385@nixpkgs.nixlore.dev>
References: <375385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375385/commits/4cc9bd1b02c152196541ea732c33666f0ec21e15
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/camlimages/camlimages.patch | 103 ------------------
 .../ocaml-modules/camlimages/default.nix      |  30 +++--
 2 files changed, 22 insertions(+), 111 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/camlimages/camlimages.patch

diff --git a/pkgs/development/ocaml-modules/camlimages/camlimages.patch b/pkgs/development/ocaml-modules/camlimages/camlimages.patch
deleted file mode 100644
index eeeaa723c206..000000000000
--- a/pkgs/development/ocaml-modules/camlimages/camlimages.patch
+++ /dev/null
@@ -1,103 +0,0 @@
-diff --git a/config/xConfigurator.ml b/config/xConfigurator.ml
-index 268df4a..73e1850 100644
---- a/config/xConfigurator.ml
-+++ b/config/xConfigurator.ml
-@@ -8,7 +8,7 @@ let (!%) fmt = Printf.sprintf fmt
- module Configurator = struct
-   include Configurator.V1
- 
--  let ( ^/ ) = Caml.Filename.concat
-+  let ( ^/ ) = Stdlib.Filename.concat
- 
-   let path_sep =
-     if Sys.win32 then
-@@ -19,7 +19,7 @@ module Configurator = struct
-   let exe = if Sys.win32 then ".exe" else ""
- 
-   let get_path () =
--    match Caml.Sys.getenv "PATH" with
-+    match Stdlib.Sys.getenv "PATH" with
-     | exception Not_found -> []
-     | s -> String.split ~on:path_sep s
- 
-@@ -27,7 +27,7 @@ module Configurator = struct
-     List.find_map dirs ~f:(fun dir ->
-       List.find_map bases ~f:(fun base ->
-         let path = dir ^/ base in
--        if Caml.Sys.file_exists path then Some path else None))
-+        if Stdlib.Sys.file_exists path then Some path else None))
- 
-   let find_program prog =
-     let prog = prog ^ exe in
-@@ -45,13 +45,13 @@ module Configurator = struct
-     | s -> 
-         (* findlib 1.7.3 installs META file for graphics 
-            even when there is no graphics library installed. *)
--        let dest = Caml.Filename.temp_file "test" ".cma" in
--        let res = match Caml.Sys.command & !% "ocamlfind ocamlc -package %s -o %s -linkpkg" n dest with
-+        let dest = Stdlib.Filename.temp_file "test" ".cma" in
-+        let res = match Stdlib.Sys.command & !% "ocamlfind ocamlc -package %s -o %s -linkpkg" n dest with
-           | 0 -> Some s
-           | _ -> None
-           | exception _ -> None
-         in
--        (try Caml.Sys.remove dest with _ -> ());
-+        (try Stdlib.Sys.remove dest with _ -> ());
-         res
-     | exception Findlib.No_such_package _ -> None
- 
-@@ -83,14 +83,14 @@ type item =
- module Make(A : sig val name : string end) = struct
-   let t = create A.name
- 
--  let log fmt = Caml.Format.eprintf fmt
-+  let log fmt = Stdlib.Format.eprintf fmt
- 
-   module Package_conf = Package_conf
-   open Package_conf
- 
-   let extract_package_conf xs =
--    Caml.List.fold_left merge empty
--      (Caml.List.map (fun item -> match item with
-+    Stdlib.List.fold_left merge empty
-+      (Stdlib.List.map (fun item -> match item with
-            | Library (Some pkc) -> pkc
-            | _ -> empty) xs)
- 
-@@ -167,8 +167,8 @@ module Make(A : sig val name : string end) = struct
-   let by_cc ~c_flags ~link_flags ~headers ~functions:fnames () =
-     log "Checking library %s by using C compiler... " (String.concat ~sep:" " link_flags);
-     let headers = "stdio.h" :: headers in
--    let includes = Caml.List.map (!% "#include <%s>") headers in
--    let fcalls = Caml.List.map (!% "  ( (void(*)()) (%s) )();") fnames in
-+    let includes = Stdlib.List.map (!% "#include <%s>") headers in
-+    let fcalls = Stdlib.List.map (!% "  ( (void(*)()) (%s) )();") fnames in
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
diff --git a/pkgs/development/ocaml-modules/camlimages/default.nix b/pkgs/development/ocaml-modules/camlimages/default.nix
index e4fff7be0fef..463b428118c6 100644
--- a/pkgs/development/ocaml-modules/camlimages/default.nix
+++ b/pkgs/development/ocaml-modules/camlimages/default.nix
@@ -2,37 +2,51 @@
   lib,
   fetchFromGitLab,
   buildDunePackage,
+  pkg-config,
   findlib,
   dune-configurator,
   cppo,
   graphics,
   lablgtk,
+  libexif,
+  libpng,
+  libjpeg,
+  libtiff,
+  giflib,
+  libwebp,
+  freetype,
   stdio,
+  xorg,
 }:
 
 buildDunePackage rec {
   pname = "camlimages";
-  version = "5.0.4";
+  version = "5.0.5-unstable-2024-11-23";
 
-  minimalOCamlVersion = "4.07";
+  minimalOCamlVersion = "5.0";
 
   src = fetchFromGitLab {
     owner = "camlspotter";
     repo = pname;
-    rev = version;
-    sha256 = "1m2c76ghisg73dikz2ifdkrbkgiwa0hcmp21f2fm2rkbf02rq3f4";
+    rev = "a9f60a4420e05d3de4ac5383c6b371d5c4d3ed80";
+    hash = "sha256-rRD+6HrTgODvc0ZlW2taCXr8dBRVvwuJ0tkPNFY6ddU=";
   };
 
-  # stdio v0.17 compatibility; also replaces `String.lowercase` with `String.lowercase_ascii`
-  patches = [ ./camlimages.patch ];
-
-  nativeBuildInputs = [ cppo ];
+  nativeBuildInputs = [ cppo pkg-config ];
   buildInputs = [
     dune-configurator
     findlib
+    giflib
     graphics
     lablgtk
+    libexif
+    libpng
+    libjpeg
+    libtiff
+    libwebp
+    freetype
     stdio
+    xorg.libXpm
   ];
 
   meta = with lib; {
