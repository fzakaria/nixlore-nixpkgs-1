From: "Malte Voos" <git@mal.tc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] vmTools.debClosureGenerator: generate less whitespace
Date: Tue, 11 Feb 2025 16:59:28 +0000
Message-ID: <381224.patch.1eda6685d73d@nixpkgs.nixlore.dev>
In-Reply-To: <381224@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224/commits/1eda6685d73db1bfd42dcbde4818503f3e640f0b
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/deb/deb-closure.pl | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/vm/deb/deb-closure.pl b/pkgs/build-support/vm/deb/deb-closure.pl
index 2d331e18dfeb..61bbc649d369 100644
--- a/pkgs/build-support/vm/deb/deb-closure.pl
+++ b/pkgs/build-support/vm/deb/deb-closure.pl
@@ -132,7 +132,7 @@ foreach my $pkgName (@toplevelPkgs) {
 print "# This is a generated file.  Do not modify!\n";
 print "# Following are the Debian packages constituting the closure of: @toplevelPkgs\n\n";
 print "{fetchurl}:\n\n";
-print "[\n\n";
+print "[\n";
 
 # Output the packages in strongly connected components.
 my %done;
@@ -148,7 +148,7 @@ foreach my $pkgName (@order) {
     }
     delete $forward{$pkgName};
 
-    print "  [\n\n" if $newComponent;
+    print "  [\n" if $newComponent;
     $newComponent = 0;
 
     my $origName = basename $cdata->{Filename};
@@ -160,10 +160,9 @@ foreach my $pkgName (@order) {
     print "      sha256 = \"$cdata->{SHA256}\";\n";
     print "      name = \"$cleanedName\";\n" if $cleanedName ne $origName;
     print "    })\n";
-    print "\n";
 
     if (keys %forward == 0) {
-        print "  ]\n\n";
+        print "  ]\n";
         $newComponent = 1;
     }
 }
