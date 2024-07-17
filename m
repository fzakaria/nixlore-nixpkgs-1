From: "Michael Glass" <me@mike.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] perlModules.PerconaToolkit: 3.2.0 -> 3.6.0
Date: Wed, 17 Jul 2024 10:17:30 +0000
Message-ID: <327877.patch.05ca727e6a61@nixpkgs.nixlore.dev>
In-Reply-To: <327877@nixpkgs.nixlore.dev>
References: <327877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327877/commits/05ca727e6a614da21d5eb53306ea081c63783fd6
X-GitHub-Login: michaelglass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../perl-modules/Percona-Toolkit/default.nix  | 35 ++++++++++++-------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/perl-modules/Percona-Toolkit/default.nix b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
index 8a86295dc45c..1c82bffb8e85 100644
--- a/pkgs/development/perl-modules/Percona-Toolkit/default.nix
+++ b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
@@ -1,23 +1,24 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPerlPackage,
-  shortenPerlShebang,
-  DBDmysql,
-  DBI,
-  IOSocketSSL,
-  TermReadKey,
+{ lib
+, fetchFromGitHub
+, buildPerlPackage
+, shortenPerlShebang
+, DBDmysql
+, DBI
+, IOSocketSSL
+, TermReadKey
+, go
+,
 }:
 
 buildPerlPackage rec {
   pname = "Percona-Toolkit";
-  version = "3.2.0";
+  version = "3.6.0";
 
   src = fetchFromGitHub {
     owner = "percona";
     repo = "percona-toolkit";
     rev = "v${version}";
-    sha256 = "084ldpskvlfm32lfss5qqzm5y9b8hf029aa4i5pcnzgb53xaxkqx";
+    sha256 = "sha256-NtyUm6swKru2VkBD+WzRN99oC3dGVguZWgFZxcOUv7E";
   };
 
   outputs = [ "out" ];
@@ -25,12 +26,19 @@ buildPerlPackage rec {
   nativeBuildInputs = [ shortenPerlShebang ];
 
   buildInputs = [
+    go
     DBDmysql
     DBI
     IOSocketSSL
     TermReadKey
   ];
 
+  # workaround for
+  # failed to initialize build cache at /homeless-shelter/Library/Caches/go-build: mkdir /homeless-shelter: read-only file system
+  preBuild = ''
+    export HOME=$TMPDIR
+  '';
+
   postInstall = ''
     shortenPerlShebang $(grep -l "/bin/env perl" $out/bin/*)
   '';
@@ -40,6 +48,9 @@ buildPerlPackage rec {
     homepage = "https://www.percona.com/software/database-tools/percona-toolkit";
     changelog = "https://docs.percona.com/percona-toolkit/release_notes.html";
     license = with lib.licenses; [ gpl2Only ];
-    maintainers = with lib.maintainers; [ izorkin ];
+    maintainers = with lib.maintainers; [
+      izorkin
+      michaelglass
+    ];
   };
 }
