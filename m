From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/24] perlPackages.EncodeIMAPUTF7: patch to fix build with 540
Date: Thu, 08 Aug 2024 19:57:11 +0000
Message-ID: <333286.patch.2a1179ccb838@nixpkgs.nixlore.dev>
In-Reply-To: <333286@nixpkgs.nixlore.dev>
References: <333286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333286/commits/2a1179ccb838f11b596f5f8029ca30f06e27f2f4
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/perl-modules/encode-imaputf7.patch | 13 +++++++++++++
 pkgs/top-level/perl-packages.nix                    |  3 +++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/perl-modules/encode-imaputf7.patch

diff --git a/pkgs/development/perl-modules/encode-imaputf7.patch b/pkgs/development/perl-modules/encode-imaputf7.patch
new file mode 100644
index 000000000000..93842cf288bc
--- /dev/null
+++ b/pkgs/development/perl-modules/encode-imaputf7.patch
@@ -0,0 +1,13 @@
+diff --git a/lib/Encode/IMAPUTF7.pm b/lib/Encode/IMAPUTF7.pm
+index 07835b9..411c57f 100644
+--- a/lib/Encode/IMAPUTF7.pm
++++ b/lib/Encode/IMAPUTF7.pm
+@@ -9,6 +9,8 @@ __PACKAGE__->Define('IMAP-UTF-7', 'imap-utf-7');
+ our $VERSION = '1.05';
+ use MIME::Base64;
+ use Encode;
++use Exporter 'import';
++our @EXPORT_OK = qw(encode decode);
+ 
+ #
+ # Algorithms taken from Unicode::String by Gisle Aas
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a34776a17979..b4e957772fdb 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -8790,6 +8790,9 @@ with self; {
       description = "IMAP modified UTF-7 encoding";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
+    patches = [
+      ../development/perl-modules/encode-imaputf7.patch
+    ];
   };
 
   EncodeJIS2K = buildPerlPackage {
