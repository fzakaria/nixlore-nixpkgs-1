From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] exiftool: add passthru.updateScript
Date: Thu, 14 Mar 2024 23:05:41 +0000
Message-ID: <296010.patch.74194ca56376@nixpkgs.nixlore.dev>
In-Reply-To: <296010@nixpkgs.nixlore.dev>
References: <296010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296010/commits/74194ca56376df5ace0e55effcdb47a1a43afd4e
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/perl-modules/ImageExifTool/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/perl-modules/ImageExifTool/default.nix b/pkgs/development/perl-modules/ImageExifTool/default.nix
index 67fc8318a7be..c61c5915e55f 100644
--- a/pkgs/development/perl-modules/ImageExifTool/default.nix
+++ b/pkgs/development/perl-modules/ImageExifTool/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , buildPerlPackage
 , fetchurl
+, gitUpdater
 , shortenPerlShebang
 }:
 
@@ -19,6 +20,12 @@ buildPerlPackage rec {
     shortenPerlShebang $out/bin/exiftool
   '';
 
+  passthru = {
+    updateScript = gitUpdater {
+      url = "https://github.com/exiftool/exiftool.git";
+    };
+  };
+
   meta = {
     description = "A tool to read, write and edit EXIF meta information";
     longDescription = ''
