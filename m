From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos-container: fail if `boot.isNspawnContainer = true` is missing
Date: Wed, 02 Oct 2024 09:50:20 +0000
Message-ID: <345899.patch.0723718d8ab7@nixpkgs.nixlore.dev>
In-Reply-To: <345899@nixpkgs.nixlore.dev>
References: <345899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345899/commits/0723718d8ab7dae08865d62c9d9717ce16a538fc
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inform the poor souls using this in production that
`boot.isNspawnContainer = true;` is required to prevent upgrades with
weird runtime errors after that.
---
 .../manual/release-notes/rl-2511.section.md   |  1 +
 .../ni/nixos-container/nixos-container.pl     | 46 +++++++++++++++++++
 pkgs/by-name/ni/nixos-container/package.nix   |  7 ++-
 3 files changed, 53 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 2ed701fb332e..f5d4aba7c70d 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -261,6 +261,7 @@
     - Existing setups can be migrated by running either
       - `nixos-container update <container-name> --config-file /path/to/the/config-file-in-use.nix`
       - `nixos-container update <container-name> --config '/* config code */'`
+      - Setting the option by hand in your configuration when using flakes.
   - In all other cases, you'll need to set this option to `true` yourself.
   - `boot.isNspawnContainer` being `true` implies [](#opt-boot.isContainer) being `true`.
 
diff --git a/pkgs/by-name/ni/nixos-container/nixos-container.pl b/pkgs/by-name/ni/nixos-container/nixos-container.pl
index 323123461fc6..9cc5176b4f44 100755
--- a/pkgs/by-name/ni/nixos-container/nixos-container.pl
+++ b/pkgs/by-name/ni/nixos-container/nixos-container.pl
@@ -8,6 +8,11 @@ use Fcntl ':flock';
 use Getopt::Long qw(:config gnu_getopt no_bundling);
 use Cwd 'abs_path';
 use Time::HiRes;
+use IPC::Run 'run';
+
+# Version::Compare et al. don't work because they do the wrong thing on e.g.
+# 25.11pre-git.
+my $nixpkgsLib = "@lib@";
 
 my $nsenter = "@util-linux@/bin/nsenter";
 my $su = "@su@";
@@ -368,6 +373,35 @@ sub runInContainer {
     die "cannot run ‘nsenter’: $!\n";
 }
 
+sub evalAttribute {
+    my ($attribute, $nixosF, $nixosConfigF, $extraArgs) = @_;
+    run [
+        "nix-instantiate", $nixosF, "-I", "nixos-config=$nixosConfigF", "-A", $attribute, "--eval"
+    ], ">", \my $result;
+    chomp $result;
+    $result =~ s/^"([^"]+)"$/$1/g;
+    return $result;
+}
+
+sub evalAttributeFlake {
+    my ($attribute) = @_;
+    run [
+        "nix", "eval", "$flake#nixosConfigurations.\"$flakeAttr\".$attribute"
+    ], ">", \my $result;
+    chomp $result;
+    $result =~ s/^"([^"]+)"$/$1/g;
+    return $result;
+}
+
+sub isAtLeast2511 {
+    my ($version) = @_;
+    run [
+        "nix-instantiate", "--eval", "-E", "with import $nixpkgsLib; versionAtLeast \"$version\" \"25.11pre-git\""
+    ], ">", \my $result;
+    chomp $result;
+    return $result eq "true";
+}
+
 # Remove a directory while recursively unmounting all mounted filesystems within
 # that directory and unmounting/removing that directory afterwards as well.
 #
@@ -426,6 +460,10 @@ elsif ($action eq "update") {
     }
 
     if (defined $flake) {
+        my $nixpkgsVersion = evalAttributeFlake "lib.version";
+        if (isAtLeast2511($nixpkgsVersion) && evalAttributeFlake("config.boot.isNspawnContainer") ne "true") {
+            die "$0: on 25.11 and newer, containers require boot.isNspawnContainer=true. Please set this in $flake";
+        }
         buildFlake();
         system("nix-env", "-p", "$profileDir/system", "--set", $systemPath) == 0
             or die "$0: failed to set container configuration\n";
@@ -441,6 +479,14 @@ elsif ($action eq "update") {
         }
 
         my $nixenvF = $nixosPath // "<nixpkgs/nixos>";
+
+        my $nixpkgsVersion = evalAttribute "pkgs.lib.version", $nixenvF, $nixosConfigFile;
+        if (isAtLeast2511($nixpkgsVersion)
+            && evalAttribute("config.boot.isNspawnContainer", $nixenvF, $nixosConfigFile) ne "true"
+        ) {
+            die "$0: on 25.11 and newer, containers require boot.isNspawnContainer=true. Refresh your configuration (or check the 25.11 release notes on how to correctly do that)";
+        }
+
         system("nix-env", "-p", "$profileDir/system",
                "-I", "nixos-config=$nixosConfigFile", "-f", $nixenvF,
                "--set", "-A", "system", @nixFlags) == 0
diff --git a/pkgs/by-name/ni/nixos-container/package.nix b/pkgs/by-name/ni/nixos-container/package.nix
index 16341e0cb70e..cd6da383696b 100644
--- a/pkgs/by-name/ni/nixos-container/package.nix
+++ b/pkgs/by-name/ni/nixos-container/package.nix
@@ -7,6 +7,7 @@
   configurationDirectory ? "/etc/nixos-containers",
   stateDirectory ? "/var/lib/nixos-containers",
   nixosTests,
+  path,
 }:
 replaceVarsWith {
   name = "nixos-container";
@@ -15,8 +16,12 @@ replaceVarsWith {
   src = ./nixos-container.pl;
 
   replacements = {
-    perl = perl.withPackages (p: [ p.FileSlurp ]);
+    perl = perl.withPackages (p: [
+      p.FileSlurp
+      p.IPCRun
+    ]);
     su = "${shadow.su}/bin/su";
+    lib = "${path + "/lib"}";
 
     inherit configurationDirectory stateDirectory util-linux;
   };
