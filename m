From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/scripts/copy-tarballs.pl: fix compat with new perl bindings
Date: Fri, 06 Jun 2025 01:59:33 +0000
Message-ID: <414397.patch.580d38bb615e@nixpkgs.nixlore.dev>
In-Reply-To: <414397@nixpkgs.nixlore.dev>
References: <414397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414397/commits/580d38bb615efe3ded145fc2ce7b1aab92b82ab2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It now supports multiple stores, so an unqualified call does not work
anymore.
---
 maintainers/scripts/copy-tarballs.pl | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/maintainers/scripts/copy-tarballs.pl b/maintainers/scripts/copy-tarballs.pl
index 30fbac6f002d..9309b1569063 100755
--- a/maintainers/scripts/copy-tarballs.pl
+++ b/maintainers/scripts/copy-tarballs.pl
@@ -22,7 +22,9 @@ use JSON;
 use Net::Amazon::S3;
 use Nix::Store;
 
-isValidPath("/nix/store/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa-foo"); # FIXME: forces Nix::Store initialisation
+my $MACHINE_LOCAL_STORE = Nix::Store->new();
+
+$MACHINE_LOCAL_STORE->isValidPath("/nix/store/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa-foo"); # FIXME: forces Nix::Store initialisation
 
 sub usage {
     die "Syntax: $0 [--dry-run] [--exclude REGEXP] [--expr EXPR | --file FILES...]\n";
@@ -216,12 +218,12 @@ elsif (defined $expr) {
             }
 
             # Substitute the output.
-            if (!isValidPath($storePath)) {
+            if (!$MACHINE_LOCAL_STORE->isValidPath($storePath)) {
                 system("nix-store", "-r", $storePath);
             }
 
             # Otherwise download the file using nix-prefetch-url.
-            if (!isValidPath($storePath)) {
+            if (!$MACHINE_LOCAL_STORE->isValidPath($storePath)) {
                 $ENV{QUIET} = 1;
                 $ENV{PRINT_PATH} = 1;
                 my $fh;
