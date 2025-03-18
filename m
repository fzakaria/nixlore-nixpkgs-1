From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-generate-config: Fix unspecified root
Date: Tue, 18 Mar 2025 08:56:05 +0000
Message-ID: <390892.patch.b82dbaf3abfe@nixpkgs.nixlore.dev>
In-Reply-To: <390892@nixpkgs.nixlore.dev>
References: <390892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390892/commits/b82dbaf3abfe30ba7625b0094c7ccf12ca6a02fc
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-generate-config.pl | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 6f1e98a585bc..ae09839d071d 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -43,7 +43,11 @@ my $kernel = "lts";
 if (-e "/etc/nixos-generate-config.conf") {
     my $cfg = new Config::IniFiles -file => "/etc/nixos-generate-config.conf";
     $outDir = $cfg->val("Defaults", "Directory") // $outDir;
-    $rootDir = $cfg->val("Defaults", "RootDirectory") // $rootDir;
+    if (defined $cfg->val("Defaults", "RootDirectory")) {
+        $rootDir = $cfg->val("Defaults", "RootDirectory");
+        $rootDir =~ s/\/*$//; # remove trailing slashes
+        $rootDir = File::Spec->rel2abs($rootDir); # resolve absolute path
+    }
     $kernel = $cfg->val("Defaults", "Kernel") // $kernel;
 }
 
@@ -62,6 +66,8 @@ for (my $n = 0; $n < scalar @ARGV; $n++) {
         $rootDir = $ARGV[$n];
         die "$0: ‘--root’ requires an argument\n" unless defined $rootDir;
         die "$0: no need to specify `/` with `--root`, it is the default\n" if $rootDir eq "/";
+        $rootDir =~ s/\/*$//; # remove trailing slashes
+        $rootDir = File::Spec->rel2abs($rootDir); # resolve absolute path
     }
     elsif ($arg eq "--force") {
         $force = 1;
@@ -85,8 +91,6 @@ for (my $n = 0; $n < scalar @ARGV; $n++) {
     }
 }
 
-$rootDir =~ s/\/*$//; # remove trailing slashes
-$rootDir = File::Spec->rel2abs($rootDir); # resolve absolute path
 die "$0: invalid kernel: '$kernel'" unless $kernel eq "lts" || $kernel eq "latest";
 
 my @attrs = ();
