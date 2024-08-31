From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspipe: 2.11 -> 2.14
Date: Sat, 31 Aug 2024 04:56:11 +0000
Message-ID: <335194.c2322772208@nixpkgs.nixlore.dev>
In-Reply-To: <335194@nixpkgs.nixlore.dev>
References: <335194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335194#issuecomment-2322772208
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran a quick search for `has_cmd` in `lesspipe.sh`:

``` console
rg '.*has_cmd\s+([A-Za-z0-9_-]+).*' --replace='$1' results/lesspipe/bin/lesspipe.sh | sort -u
```

and compared it with the current list of commands in `fake`:

``` diff
--- cmd.script	2024-08-31 00:53:24.189258672 -0400
+++ cmd.fake	2024-08-31 00:48:10.464581476 -0400
@@ -1,13 +1,19 @@
-7z
 7za
 7zr
-7zz
+antiword
+ar
 archive_color
+bat
+batcat
+broken_catppt
+brotli
 bsdtar
+bzip2
 cabextract
 catdoc
 ccze
-column
+code2color
+compress
 cpio
 csvlook
 csvtable
@@ -16,26 +22,23 @@
 dtc
 dvi2tty
 elinks
-excel2csv
-exiftool
 gpg
 groff
+gzip
 h5dump
 html2text
 id3v2
-identify
-in2csv
 isoinfo
 jq
 lessfilter
 libreoffice
 lynx
 lz4
-man
+lzip
+lzma
 mandoc
 matdump
 mdcat
-mediainfo
 ncdump
 odt2txt
 openssl
@@ -50,20 +53,20 @@
 pptx2md
 procyon
 ps2ascii
+pygmentize
 rar
-rpm
 rpm2cpio
 snap
+source-highlight
 sxw2txt
-tput
 unrar
 unrtf
-unsquashfs
 unzip
+vimcolor
 w3m
 wvText
-xls2csv
 xlscat
 xmq
+xz
 zlib-flate
 zstd
```
