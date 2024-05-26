From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] openssl: remove $CC reference
Date: Sun, 26 May 2024 19:09:45 +0000
Message-ID: <314920.patch.14de2c53ec40@nixpkgs.nixlore.dev>
In-Reply-To: <314920@nixpkgs.nixlore.dev>
References: <314920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314920/commits/14de2c53ec40056d170fdb7f0855758ab62a13b4
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openssl/default.nix |  4 +++-
 .../openssl/remove-cflags-references.patch     | 18 ++++++++++++++++++
 2 files changed, 21 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/openssl/remove-cflags-references.patch

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 5ddb26798af5..f9ef18893d4b 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -28,7 +28,9 @@ let
       inherit hash;
     };
 
-    inherit patches;
+    patches = patches ++ [
+      ./remove-cflags-references.patch
+    ];
 
     postPatch = ''
       patchShebangs Configure
diff --git a/pkgs/development/libraries/openssl/remove-cflags-references.patch b/pkgs/development/libraries/openssl/remove-cflags-references.patch
new file mode 100644
index 000000000000..bfe77f7b3279
--- /dev/null
+++ b/pkgs/development/libraries/openssl/remove-cflags-references.patch
@@ -0,0 +1,18 @@
+--- a/util/mkbuildinf.pl
++++ b/util/mkbuildinf.pl
+@@ -12,6 +12,15 @@
+ my ($cflags, $platform) = @ARGV;
+ $cflags = "compiler: $cflags";
+ 
++# OpenSSL is part of the stdenv bootstrap, but also removeReferencesTo on Darwin
++# requires signingUtils that, in turn, requires OpenSSL, causing infinite
++# recursion. To break the cycle, we make OpenSSL build system aware of the Nix
++# build environment and remove store references from the embedded cflags string
++# at build time. This is arguably cleaner approach as we still retain this
++# information if some dependency needs it, but don’t have to modify and
++# potentially fixup the resulting binaries.
++$cflags =~ s/(\Q$ENV{NIX_STORE}\E)\/[a-z0-9]{32}-/$1\/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-/g;
++
+ my $date = gmtime($ENV{'SOURCE_DATE_EPOCH'} || time()) . " UTC";
+ 
+ print <<"END_OUTPUT";
