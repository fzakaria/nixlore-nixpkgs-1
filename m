From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pdf-parser: add updateScript
Date: Sun, 15 Sep 2024 08:16:21 +0000
Message-ID: <342003.patch.684c0e50607a@nixpkgs.nixlore.dev>
In-Reply-To: <342003@nixpkgs.nixlore.dev>
References: <342003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342003/commits/684c0e50607a1180b828a193bb1bfee5248ba0ee
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pdf-parser/default.nix | 35 ++++++++++++++++++++------
 1 file changed, 27 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/pdf-parser/default.nix b/pkgs/tools/misc/pdf-parser/default.nix
index 593960c4d2cf..614bb9d30826 100644
--- a/pkgs/tools/misc/pdf-parser/default.nix
+++ b/pkgs/tools/misc/pdf-parser/default.nix
@@ -1,12 +1,19 @@
-{ lib, python3Packages, fetchzip }:
+{
+  lib,
+  python3Packages,
+  fetchzip,
+  writeScript,
+}:
 
-python3Packages.buildPythonApplication {
+python3Packages.buildPythonApplication rec {
   pname = "pdf-parser";
   version = "0.7.4";
 
   src = fetchzip {
-    url = "https://didierstevens.com/files/software/pdf-parser_V0_7_4.zip";
-    sha256 = "1j39yww2yl4cav8xgd4zfl5jchbbkvffnrynkamkzvz9dd5np2mh";
+    url = "https://didierstevens.com/files/software/pdf-parser_V${
+      lib.replaceStrings [ "." ] [ "_" ] version
+    }.zip";
+    hash = "sha256-sIprS2vp7z+rmtZn69yea0EmC3WftNfRVoxQLzj3acg=";
   };
 
   format = "other";
@@ -20,16 +27,28 @@ python3Packages.buildPythonApplication {
       --replace '/usr/bin/python' '${python3Packages.python}/bin/python'
   '';
 
-  meta = with lib; {
+  passthru.updateScript = writeScript "update-pdf-parser" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p common-updater-scripts curl pcre2
+
+    set -eu -o pipefail
+
+    version="$(curl -s https://blog.didierstevens.com/programs/pdf-tools/ |
+      pcre2grep -O '$1.$2.$3' '\bpdf-parser_V(\d+)_(\d+)_(\d+)\.zip\b.*')"
+
+    update-source-version "$UPDATE_NIX_ATTR_PATH" "$version"
+  '';
+
+  meta = {
     description = "Parse a PDF document";
     longDescription = ''
       This tool will parse a PDF document to identify the fundamental elements used in the analyzed file.
       It will not render a PDF document.
     '';
     homepage = "https://blog.didierstevens.com/programs/pdf-tools/";
-    license = licenses.publicDomain;
-    maintainers = [ maintainers.lightdiscord ];
-    platforms = platforms.all;
+    license = lib.licenses.publicDomain;
+    maintainers = [ lib.maintainers.lightdiscord ];
+    platforms = lib.platforms.all;
     mainProgram = "pdf-parser.py";
   };
 }
