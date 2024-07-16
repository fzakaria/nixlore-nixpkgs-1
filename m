From: "Michael Glass" <me@mike.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] perlModules.PerconaToolkit: add meta.changelog
Date: Tue, 16 Jul 2024 13:08:44 +0000
Message-ID: <327647.patch.245230e640d0@nixpkgs.nixlore.dev>
In-Reply-To: <327647@nixpkgs.nixlore.dev>
References: <327647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327647/commits/245230e640d080aa6616a6876ec7bd7c18776e79
X-GitHub-Login: michaelglass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../perl-modules/Percona-Toolkit/default.nix  | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/perl-modules/Percona-Toolkit/default.nix b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
index 6a115732e710..8a86295dc45c 100644
--- a/pkgs/development/perl-modules/Percona-Toolkit/default.nix
+++ b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
@@ -1,5 +1,12 @@
-{ lib, fetchFromGitHub, buildPerlPackage, shortenPerlShebang
-, DBDmysql, DBI, IOSocketSSL, TermReadKey
+{
+  lib,
+  fetchFromGitHub,
+  buildPerlPackage,
+  shortenPerlShebang,
+  DBDmysql,
+  DBI,
+  IOSocketSSL,
+  TermReadKey,
 }:
 
 buildPerlPackage rec {
@@ -17,7 +24,12 @@ buildPerlPackage rec {
 
   nativeBuildInputs = [ shortenPerlShebang ];
 
-  buildInputs = [ DBDmysql DBI IOSocketSSL TermReadKey ];
+  buildInputs = [
+    DBDmysql
+    DBI
+    IOSocketSSL
+    TermReadKey
+  ];
 
   postInstall = ''
     shortenPerlShebang $(grep -l "/bin/env perl" $out/bin/*)
@@ -26,6 +38,7 @@ buildPerlPackage rec {
   meta = {
     description = "Collection of advanced command-line tools to perform a variety of MySQL and system tasks";
     homepage = "https://www.percona.com/software/database-tools/percona-toolkit";
+    changelog = "https://docs.percona.com/percona-toolkit/release_notes.html";
     license = with lib.licenses; [ gpl2Only ];
     maintainers = with lib.maintainers; [ izorkin ];
   };
