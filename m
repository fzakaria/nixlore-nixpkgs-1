From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nixos-generate-config: Add config file
Date: Thu, 14 Nov 2024 12:11:15 +0000
Message-ID: <355893.patch.6f1b07005627@nixpkgs.nixlore.dev>
In-Reply-To: <355893@nixpkgs.nixlore.dev>
References: <355893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355893/commits/6f1b07005627f29cff02eb2a35830789fa5456f1
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/installer/tools/nixos-generate-config.pl  | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 10ff1aeafd05..1168abafb157 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -7,6 +7,7 @@ use File::Path;
 use File::Basename;
 use File::Slurp;
 use File::stat;
+use Config::IniFiles;
 
 umask(0022);
 
@@ -38,6 +39,12 @@ my $noFilesystems = 0;
 my $flake = 0;
 my $showHardwareConfig = 0;
 
+if (-e "/etc/nixos-generate-config.conf") {
+    my $cfg = new Config::IniFiles -file => "/etc/nixos-generate-config.conf";
+    $outDir = $cfg->val("Defaults", "Directory") // $outDir;
+    $rootDir = $cfg->val("Defaults", "RootDirectory") // $rootDir;
+}
+
 for (my $n = 0; $n < scalar @ARGV; $n++) {
     my $arg = $ARGV[$n];
     if ($arg eq "--help") {
@@ -53,8 +60,6 @@ for (my $n = 0; $n < scalar @ARGV; $n++) {
         $rootDir = $ARGV[$n];
         die "$0: ‘--root’ requires an argument\n" unless defined $rootDir;
         die "$0: no need to specify `/` with `--root`, it is the default\n" if $rootDir eq "/";
-        $rootDir =~ s/\/*$//; # remove trailing slashes
-        $rootDir = File::Spec->rel2abs($rootDir); # resolve absolute path
     }
     elsif ($arg eq "--force") {
         $force = 1;
@@ -73,6 +78,8 @@ for (my $n = 0; $n < scalar @ARGV; $n++) {
     }
 }
 
+$rootDir =~ s/\/*$//; # remove trailing slashes
+$rootDir = File::Spec->rel2abs($rootDir); # resolve absolute path
 
 my @attrs = ();
 my @kernelModules = ();
