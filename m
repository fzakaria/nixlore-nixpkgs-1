From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] exiftool: add passthru.tests.version
Date: Thu, 14 Mar 2024 23:05:42 +0000
Message-ID: <296010.patch.0dfa68647420@nixpkgs.nixlore.dev>
In-Reply-To: <296010@nixpkgs.nixlore.dev>
References: <296010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296010/commits/0dfa68647420b93080a04508dda41476cccc0cd0
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/perl-modules/ImageExifTool/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/perl-modules/ImageExifTool/default.nix b/pkgs/development/perl-modules/ImageExifTool/default.nix
index c61c5915e55f..54ff6c9b2a04 100644
--- a/pkgs/development/perl-modules/ImageExifTool/default.nix
+++ b/pkgs/development/perl-modules/ImageExifTool/default.nix
@@ -1,9 +1,11 @@
 { lib
 , stdenv
 , buildPerlPackage
+, exiftool
 , fetchurl
 , gitUpdater
 , shortenPerlShebang
+, testers
 }:
 
 buildPerlPackage rec {
@@ -21,6 +23,11 @@ buildPerlPackage rec {
   '';
 
   passthru = {
+    tests.version = testers.testVersion {
+      inherit version;
+      command = "${lib.getExe exiftool} -ver";
+      package = exiftool;
+    };
     updateScript = gitUpdater {
       url = "https://github.com/exiftool/exiftool.git";
     };
