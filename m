From: "Kiara Grouwstra" <kiara.grouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lesspipe: 2.11 -> 2.14
Date: Fri, 16 Aug 2024 19:22:55 +0000
Message-ID: <335194.patch.55517483508f@nixpkgs.nixlore.dev>
In-Reply-To: <335194@nixpkgs.nixlore.dev>
References: <335194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335194/commits/55517483508fcb48701a84e68c32bab10be08353
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lesspipe/default.nix | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
index b2c310bc5f40..5c1134e1f162 100644
--- a/pkgs/tools/misc/lesspipe/default.nix
+++ b/pkgs/tools/misc/lesspipe/default.nix
@@ -16,17 +16,18 @@
 , gnutar
 , iconv
 , ncurses
+, squashfsTools
 }:
 
 stdenv.mkDerivation rec {
   pname = "lesspipe";
-  version = "2.11";
+  version = "2.14";
 
   src = fetchFromGitHub {
     owner = "wofr06";
     repo = "lesspipe";
     rev = "v${version}";
-    hash = "sha256-jJrKiRdrargk0JzcPWxBZGyOpMfTIONHG8HNRecazVo=";
+    hash = "sha256-SEFyiKxfKC2Rx5tQ2OK8zEiCBFex2kZUY/vnnDsdCoc=";
   };
 
   nativeBuildInputs = [ perl makeWrapper ];
@@ -61,19 +62,22 @@ stdenv.mkDerivation rec {
         iconv
         procps
         ncurses
+        squashfsTools
       ];
       keep = [ "$prog" "$c1" "$c2" "$c3" "$c4" "$c5" "$cmd" "$colorizer" "$HOME" ];
       fake = {
         # script guards usage behind has_cmd test function, it's safe to leave these external and optional
         external = [
-          "cpio" "isoinfo" "cabextract" "bsdtar" "rpm2cpio" "bsdtar" "unzip" "ar" "unrar" "rar" "7zr" "7za" "isoinfo"
-          "gzip" "bzip2" "lzip" "lzma" "xz" "brotli" "compress" "zstd" "lz4"
-          "archive_color" "bat" "batcat" "pygmentize" "source-highlight" "vimcolor" "code2color"
-
-          "w3m" "lynx" "elinks" "html2text" "dtc" "pdftotext" "pdftohtml" "pdfinfo" "ps2ascii" "procyon" "ccze"
-          "mdcat" "pandoc" "docx2txt" "libreoffice" "pptx2md" "mdcat" "xlscat" "odt2txt" "wvText" "antiword" "catdoc"
-          "broken_catppt" "sxw2txt" "groff" "mandoc" "unrtf" "dvi2tty" "pod2text" "perldoc" "h5dump" "ncdump" "matdump"
-          "djvutxt" "openssl" "gpg" "plistutil" "plutil" "id3v2" "csvlook" "jq" "zlib-flate" "lessfilter"
+          "7z" "7za" "7zr" "7zz" "antiword" "ar" "archive_color" "bat" "batcat" "broken_catppt" "brotli" "bsdtar" "bzip2"
+          "cabextract" "catdoc" "ccze" "code2color" "column" "compress" "cpio" "csvlook" "csvtable"
+          "djvutxt" "docx2txt" "dtc" "dvi2tty" "elinks" "excel2csv" "exiftool" "gpg" "groff" "gzip"
+          "h5dump" "html2text" "id3v2" "identify" "in2csv" "isoinfo" "jq"
+          "lessfilter" "libreoffice" "lynx" "lz4" "lzip" "lzma"
+          "man" "mandoc" "matdump" "mdcat" "mediainfo" "ncdump" "odt2txt" "openssl"
+          "pandoc" "pdfinfo" "pdftohtml" "pdftotext" "perldoc" "plistutil" "plutil"
+          "pod2text" "pptx2md" "procyon" "ps2ascii" "pygmentize" "rar" "rpm" "rpm2cpio" "snap" "source-highlight"
+          "sxw2txt" "tput" "unrar" "unrtf" "unsquashfs" "unzip" "vimcolor" "w3m" "wvText"
+          "xls2csv" "xlscat" "xmq" "xz" "zlib-flate" "zstd"
         ] ++ lib.optional (stdenv.isDarwin || stdenv.isFreeBSD) [
           # resholve only identifies this on darwin/bsd
           # call site is guarded by || so it's safe to leave dynamic
