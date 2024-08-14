From: "jecaro" <jeancharles.quillet@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slimserver: Fix bug in scanner
Date: Wed, 14 Aug 2024 13:53:53 +0000
Message-ID: <334625.patch.a7e36ccd9bdc@nixpkgs.nixlore.dev>
In-Reply-To: <334625@nixpkgs.nixlore.dev>
References: <334625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334625/commits/a7e36ccd9bdce8c1192812263f5e9bfb19a00cc4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs version of FileNext Perl package (1.18) is incompatible with
slimserver. Using it make the scanner skips most of the file. See
https://github.com/LMS-Community/slimserver/pull/1140

Using the vendor version (1.06) fixes the issue.

(cherry picked from commit 93da4cdf115a03d5ab020197305c2f96c37e682a)
---
 pkgs/by-name/sl/slimserver/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slimserver/package.nix b/pkgs/by-name/sl/slimserver/package.nix
index 4e5b2e45fd31..fc4cd327cb25 100644
--- a/pkgs/by-name/sl/slimserver/package.nix
+++ b/pkgs/by-name/sl/slimserver/package.nix
@@ -78,7 +78,7 @@ perlPackages.buildPerlPackage rec {
       ExporterLite
       FileBOM
       FileCopyRecursive
-      FileNext
+      # FileNext # https://github.com/LMS-Community/slimserver/pull/1140
       FileReadBackwards
       FileSlurp
       FileWhich
@@ -125,10 +125,11 @@ perlPackages.buildPerlPackage rec {
     rm -rf Bin
 
     # remove most vendored modules, keeping necessary ones
-    mkdir -p CPAN_used/Class/C3/ CPAN_used/SQL
+    mkdir -p CPAN_used/Class/C3/ CPAN_used/SQL/ CPAN_used/File/
     rm -r CPAN/SQL/Abstract/Limit.pm
     cp -rv CPAN/Class/C3/Componentised.pm CPAN_used/Class/C3/
     cp -rv CPAN/DBIx CPAN_used/
+    cp -rv CPAN/File/Next.pm CPAN_used/File/
     cp -rv CPAN/Log CPAN_used/
     cp -rv CPAN/SQL/* CPAN_used/SQL/
     rm -r CPAN
