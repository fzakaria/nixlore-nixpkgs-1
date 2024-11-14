From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nixos-generate-config: Set linuxPackages_latest when ISO boots latest kernel
Date: Thu, 14 Nov 2024 12:11:16 +0000
Message-ID: <355893.patch.674a41e91344@nixpkgs.nixlore.dev>
In-Reply-To: <355893@nixpkgs.nixlore.dev>
References: <355893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355893/commits/674a41e913441d6010fbf42d290bd590a8fb028e
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/latest-kernel.nix |  4 ++++
 .../tools/manpages/nixos-generate-config.8       |  4 ++++
 .../installer/tools/nixos-generate-config.pl     | 16 ++++++++++++++++
 nixos/modules/installer/tools/tools.nix          |  7 ++++++-
 4 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/latest-kernel.nix b/nixos/modules/installer/cd-dvd/latest-kernel.nix
index ac2baaf9ff69..53b9af38ba0b 100644
--- a/nixos/modules/installer/cd-dvd/latest-kernel.nix
+++ b/nixos/modules/installer/cd-dvd/latest-kernel.nix
@@ -2,4 +2,8 @@
 {
   boot.kernelPackages = pkgs.linuxPackages_latest;
   boot.supportedFilesystems.zfs = false;
+  environment.etc."nixos-generate-config.conf".text = ''
+    [Defaults]
+    Kernel=latest
+  '';
 }
diff --git a/nixos/modules/installer/tools/manpages/nixos-generate-config.8 b/nixos/modules/installer/tools/manpages/nixos-generate-config.8
index 33afcc2d3b02..622a4a2c1180 100644
--- a/nixos/modules/installer/tools/manpages/nixos-generate-config.8
+++ b/nixos/modules/installer/tools/manpages/nixos-generate-config.8
@@ -13,6 +13,7 @@
 .Op Fl -root Ar root
 .Op Fl -dir Ar dir
 .Op Fl -flake
+.Op Fl -kernel Ar <lts|latest>
 .
 .
 .
@@ -66,6 +67,9 @@ instead of
 .Pa /etc/nixos Ns
 \&.
 .
+.It Fl -kernel Ar <lts|latest>
+Set the kernel in the generated configuration file.
+.
 .It Fl -force
 Overwrite
 .Pa /etc/nixos/configuration.nix
diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 1168abafb157..6f1e98a585bc 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -38,11 +38,13 @@ my $force = 0;
 my $noFilesystems = 0;
 my $flake = 0;
 my $showHardwareConfig = 0;
+my $kernel = "lts";
 
 if (-e "/etc/nixos-generate-config.conf") {
     my $cfg = new Config::IniFiles -file => "/etc/nixos-generate-config.conf";
     $outDir = $cfg->val("Defaults", "Directory") // $outDir;
     $rootDir = $cfg->val("Defaults", "RootDirectory") // $rootDir;
+    $kernel = $cfg->val("Defaults", "Kernel") // $kernel;
 }
 
 for (my $n = 0; $n < scalar @ARGV; $n++) {
@@ -73,6 +75,11 @@ for (my $n = 0; $n < scalar @ARGV; $n++) {
     elsif ($arg eq "--flake") {
         $flake = 1;
     }
+    elsif ($arg eq "--kernel") {
+        $n++;
+        $kernel = $ARGV[$n];
+        die "$0: ‘--kernel’ requires an argument\n" unless defined $kernel;
+    }
     else {
         die "$0: unrecognized argument ‘$arg’\n";
     }
@@ -80,6 +87,7 @@ for (my $n = 0; $n < scalar @ARGV; $n++) {
 
 $rootDir =~ s/\/*$//; # remove trailing slashes
 $rootDir = File::Spec->rel2abs($rootDir); # resolve absolute path
+die "$0: invalid kernel: '$kernel'" unless $kernel eq "lts" || $kernel eq "latest";
 
 my @attrs = ();
 my @kernelModules = ();
@@ -716,6 +724,14 @@ EOF
 EOF
         }
 
+        if ($kernel eq "latest") {
+            $bootLoaderConfig .= <<EOF;
+
+  # Use latest kernel.
+  boot.kernelPackages = pkgs.linuxPackages_latest;
+EOF
+        }
+
         my $networkingDhcpConfig = generateNetworkingDhcpConfig();
 
         my $xserverConfig = generateXserverConfig();
diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 9dbb75452ee6..74a22b1b6b36 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -30,7 +30,12 @@ let
     name = "nixos-generate-config";
     src = ./nixos-generate-config.pl;
     replacements = {
-      perl = "${pkgs.perl.withPackages (p: [ p.FileSlurp ])}/bin/perl";
+      perl = "${
+        pkgs.perl.withPackages (p: [
+          p.FileSlurp
+          p.ConfigIniFiles
+        ])
+      }/bin/perl";
       hostPlatformSystem = pkgs.stdenv.hostPlatform.system;
       detectvirt = "${config.systemd.package}/bin/systemd-detect-virt";
       btrfs = "${pkgs.btrfs-progs}/bin/btrfs";
