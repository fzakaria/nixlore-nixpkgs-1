From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k2pdfopt: fix build against mupdf >= 1.26.0
Date: Thu, 19 Jun 2025 17:55:01 +0000
Message-ID: <418215.patch.46bbbadb7d2b@nixpkgs.nixlore.dev>
In-Reply-To: <418215@nixpkgs.nixlore.dev>
References: <418215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418215/commits/46bbbadb7d2b08b82525263cee652a6ae6c5c3d2
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../k2/k2pdfopt/mupdf-k2pdfopt-fixup.patch    | 20 +++++++++
 pkgs/by-name/k2/k2pdfopt/package.nix          | 44 +++++--------------
 2 files changed, 30 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/k2/k2pdfopt/mupdf-k2pdfopt-fixup.patch

diff --git a/pkgs/by-name/k2/k2pdfopt/mupdf-k2pdfopt-fixup.patch b/pkgs/by-name/k2/k2pdfopt/mupdf-k2pdfopt-fixup.patch
new file mode 100644
index 000000000000..a57187ad0f16
--- /dev/null
+++ b/pkgs/by-name/k2/k2pdfopt/mupdf-k2pdfopt-fixup.patch
@@ -0,0 +1,20 @@
+mupdf_patch: resolve merge conflicts
+
+mupdf_patch no longer applies cleanly against mupdf >= 1.25.0, due to merge conflicts in source/fitz/stext-device.c::fz_new_stext_device arising from the following commits
+* https://cgit.ghostscript.com/cgi-bin/cgit.cgi/mupdf.git/diff/source/fitz/stext-device.c?id=bd8d337939f36f55b96cb6984f5c7bbf2f488ce0#:~:text=14%20%40%40-,fz%5Fnew%5Fstext%5Fdevice%28
+* https://cgit.ghostscript.com/cgi-bin/cgit.cgi/mupdf.git/diff/source/fitz/stext-device.c?id=3c260284afce11bb50f32950a7c9f64e6af1af15#:~:text=11%20%40%40-,fz%5Fnew%5Fstext%5Fdevice%28
+This patch resolves these merge conflicts.
+---
++++
+@@ -15,7 +15,7 @@
+-@@ -971,6 +971,9 @@
+- 
+- 	if (opts)
+- 		dev->flags = opts->flags;
++@@ -2460,6 +2460,9 @@ fz_new_stext_device(fz_context *ctx, fz_stext_page *page, const fz_stext_options
++ 			dev->super.stroke_path = fz_stext_stroke_path;
++ 		}
++ 	}
+ +/* willus mod */
+ +else dev->flags=0;
+ +
diff --git a/pkgs/by-name/k2/k2pdfopt/package.nix b/pkgs/by-name/k2/k2pdfopt/package.nix
index 110cc469c0a9..927f59b4b11f 100644
--- a/pkgs/by-name/k2/k2pdfopt/package.nix
+++ b/pkgs/by-name/k2/k2pdfopt/package.nix
@@ -4,7 +4,6 @@
   runCommand,
   fetchzip,
   fetchurl,
-  fetchpatch,
   fetchFromGitHub,
   cmake,
   jbig2dec,
@@ -64,6 +63,7 @@ let
       name,
       src,
       patchCommands,
+      fixupCommands ? "",
     }:
     runCommand "${name}-k2pdfopt.patch" { inherit src; } ''
       unpackPhase
@@ -77,12 +77,14 @@ let
       popd >/dev/null
 
       diff -Naur $orig $new > $out || true
+
+      ${fixupCommands}
     '';
 
   pname = "k2pdfopt";
   version = "2.55";
   k2pdfopt_src = fetchzip {
-    url = "http://www.willus.com/${pname}/src/${pname}_v${version}_src.zip";
+    url = "https://www.willus.com/${pname}/src/${pname}_v${version}_src.zip";
     hash = "sha256-orQNDXQkkcCtlA8wndss6SiJk4+ImiFCG8XRLEg963k=";
   };
 in
@@ -135,44 +137,18 @@ stdenv.mkDerivation rec {
           cp ${k2pdfopt_src}/mupdf_mod/{filter-basic,font,stext-device,string}.c ./source/fitz/
           cp ${k2pdfopt_src}/mupdf_mod/pdf-* ./source/pdf/
         '';
+        # manually fix merge conflicts in the generated patch
+        fixupCommands = ''
+          patch $out ${./mupdf-k2pdfopt-fixup.patch}
+        '';
       };
-      # mupdf_patch no longer applies cleanly against mupdf 1.25.0 or later, due to a conflicting
-      # hunk (mupdf_conflict) introduced in commit bd8d337939f36f55b96cb6984f5c7bbf2f488ce0 of mupdf.
-      # This merge conflict can be resolved as desired by reverting mupdf_conflict, applying mupdf_patch,
-      # and finally reapplying mupdf_conflict, with an increased fuzz factor (see mupdf_modded below).
-      # TODO: remove workaround with conflicting hunk when mupdf in k2pdfopt is updated to 1.25.0 or later
-      mupdf_conflict =
-        hash: revert:
-        fetchpatch {
-          name = "mupdf-conflicting-hunk" + (lib.optionalString revert "-reverted") + ".patch";
-          url = "https://github.com/ArtifexSoftware/mupdf/commit/bd8d337939f36f55b96cb6984f5c7bbf2f488ce0.patch";
-          inherit hash revert;
-          includes = [ "source/fitz/stext-device.c" ];
-          postFetch = ''
-            filterdiff -#6 "$out" > "$tmpfile"
-            mv "$tmpfile" "$out"
-          '';
-        };
       mupdf_modded = mupdf.overrideAttrs (
         {
           patches ? [ ],
           ...
         }:
         {
-          # The fuzz factor is increased to automatically resolve the merge conflict.
-          patchFlags = [
-            "-p1"
-            "-F3"
-          ];
-          # Reverting and reapplying the conflicting hunk is necessary, otherwise the result will be faulty.
-          patches = patches ++ [
-            # revert conflicting hunk
-            (mupdf_conflict "sha256-24tl9YBuZBYhb12yY3T0lKsA7NswfK0QcMYhb2IpepA=" true)
-            # apply modifications
-            mupdf_patch
-            # reapply conflicting hunk
-            (mupdf_conflict "sha256-bnBV7LyX1w/BXxBFF1bkA8x+/0I9Am33o8GiAeEKHYQ=" false)
-          ];
+          patches = patches ++ [ mupdf_patch ];
           # This function is missing in font.c, see font-win32.c
           postPatch = ''
             echo "void pdf_install_load_system_font_funcs(fz_context *ctx) {}" >> source/fitz/font.c
@@ -276,7 +252,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Optimizes PDF/DJVU files for mobile e-readers (e.g. the Kindle) and smartphones";
-    homepage = "http://www.willus.com/k2pdfopt";
+    homepage = "https://www.willus.com/k2pdfopt";
     changelog = "https://www.willus.com/k2pdfopt/k2pdfopt_version.txt";
     license = licenses.gpl3;
     platforms = platforms.linux;
