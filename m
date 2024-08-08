From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] perlPackages.CPANMetaRequirements: init at 2.143
Date: Thu, 08 Aug 2024 17:12:02 +0000
Message-ID: <333265.patch.d9e571500285@nixpkgs.nixlore.dev>
In-Reply-To: <333265@nixpkgs.nixlore.dev>
References: <333265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333265/commits/d9e571500285d7e6bef35e5791a911b98df8e684
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is a part of Perl core, so normally we set it to `null` but
CPAN::Meta::Requirements::Dynamic requires a newer version than the one
provided in perl-5.38
---
 pkgs/top-level/perl-packages.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 7335e1b7ecdc..ae9769f22baa 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -4878,6 +4878,22 @@ with self; {
     };
   };
 
+  CPANMetaRequirements = buildPerlPackage {
+    # CPAN::Meta::Requirements is part of core, but CPAN::Requirements::Dynamic
+    # 0.001 needs newer than what's in perl-5.38
+    pname = "CPAN-Meta-Requirements";
+    version = "2.143";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/CPAN-Meta-Requirements-2.143.tar.gz";
+      hash = "sha256-bsfkaXu1qM6g7jyL1dSyDOCGFoqAhHeNbnpMNzVv34s=";
+    };
+    meta = {
+      homepage = "https://github.com/Perl-Toolchain-Gang/CPAN-Meta-Requirements";
+      description = "A set of version requirements for a CPAN dist";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   CPANPerlReleases = buildPerlPackage {
     pname = "CPAN-Perl-Releases";
     version = "5.20230920";
@@ -29290,7 +29306,7 @@ with self; {
   AttributeHandlers = null; # part of Perl 5.26
   base = null; # part of Perl 5.26
   CPANMeta = null; # part of Perl 5.26
-  CPANMetaRequirements = null; # part of Perl 5.26
+  # CPANMetaRequirements = null; # part of Perl 5.26
   CPANMetaYAML = null; # part of Perl 5.26
   DigestMD5 = null; # part of Perl 5.26
   LocaleMaketext = null; # part of Perl 5.26
