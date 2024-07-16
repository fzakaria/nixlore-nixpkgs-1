From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] nixos/tools: Add support for templates in nixos-generate-config
Date: Tue, 16 Jul 2024 20:50:14 +0000
Message-ID: <327740.patch.4a023799e3be@nixpkgs.nixlore.dev>
In-Reply-To: <327740@nixpkgs.nixlore.dev>
References: <327740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327740/commits/4a023799e3bea9ef91a9cfb05181687e0ab468ef
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installer/tools/nixos-generate-config.pl  | 50 +++++++++++++++++++
 nixos/modules/installer/tools/tools.nix       | 22 ++++++++
 2 files changed, 72 insertions(+)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index cf4173638b1a..e9252d726433 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -36,6 +36,7 @@ my $rootDir = ""; # = /
 my $force = 0;
 my $noFilesystems = 0;
 my $showHardwareConfig = 0;
+my $configTemplate = "none";
 
 for (my $n = 0; $n < scalar @ARGV; $n++) {
     my $arg = $ARGV[$n];
@@ -64,12 +65,38 @@ for (my $n = 0; $n < scalar @ARGV; $n++) {
     elsif ($arg eq "--show-hardware-config") {
         $showHardwareConfig = 1;
     }
+    elsif ($arg eq "--template") {
+        $n++;
+        die "$0: '$arg' requires an argument\n" unless defined $ARGV[$n];
+        $configTemplate = $ARGV[$n];
+    }
     else {
         die "$0: unrecognized argument ‘$arg’\n";
     }
 }
 
 
+# Resolve template aliases
+# alias is <templateName>.alias containing only the template name
+my $i = 0;
+while (-f "@templateDir@/$configTemplate.alias") {
+    if ($i > 10) {
+        die "Too many template aliases, possible loop detected";
+    }
+    $configTemplate = read_file("@templateDir@/$configTemplate.alias");
+    chomp $configTemplate;
+    $i++;
+}
+
+my $templateDir = "";
+
+if (-d "@templateDir@/$configTemplate") {
+    $templateDir = "@templateDir@/$configTemplate";
+} elsif ($configTemplate ne "none") {
+    die "Template $configTemplate not found";
+}
+
+
 my @attrs = ();
 my @kernelModules = ();
 my @initrdKernelModules = ();
@@ -703,9 +730,32 @@ EOF
         write_file($fn, <<EOF);
 @configuration@
 EOF
+        # Apply template
+
+        if ($templateDir ne "") {
+            my $templateFiles = `find $templateDir -type f`;
+            my @templateFiles = split /\n/, $templateFiles;
+            foreach my $templateFile (@templateFiles) {
+                # Ignore configuration.nix and hardware-configuration.nix
+                next if $templateFile =~ /configuration.nix$/;
+                next if $templateFile =~ /hardware-configuration.nix$/;
+
+                (my $relativePath = $templateFile) =~ s/^$templateDir//;
+                my $targetPath = "$outDir$relativePath";
+                my $targetDir = dirname($targetPath);
+
+                my $templateContent = read_file($templateFile);
+                print STDERR "writing $targetPath...\n";
+                mkpath($targetDir, 0, 0755);
+                write_file($targetPath, $templateContent);
+            }
+        }
         print STDERR "For more hardware-specific settings, see https://github.com/NixOS/nixos-hardware.\n"
     } else {
         print STDERR "warning: not overwriting existing $fn\n";
+        if ($templateDir ne "") {
+            print STDERR "warning: template files were not applied\n  if you want to apply template, consider using --dir and copy template files over manually.\n";
+        }
     }
 }
 
diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 7f16b97440c1..da78a2f03877 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -49,6 +49,28 @@ let
     inherit (config.system.nixos-generate-config) configuration desktopConfiguration;
     xserverEnabled = config.services.xserver.enable;
     manPage = ./manpages/nixos-generate-config.8;
+    templateDir = pkgs.substituteAllFiles {
+      name = "nixos-generate-config-templates";
+      src = ./config-templates;
+      files = let
+        # all files in the templates directory, and subdirectories
+        getFiles = base: lib.pipe (getFiles' base ".") [
+          lib.attrNames
+          (lib.map (path: lib.removePrefix (builtins.toString base) path))
+        ];
+        getFiles' = base: dir: lib.pipe "${base}/${dir}" [
+          builtins.readDir
+          (lib.concatMapAttrs (name: type:
+            if type == "directory" then
+              lib.concatMapAttrs (name: type: { "${dir}/${name}" = type; } ) (getFiles' base "${dir}/${name}")
+            else { "${dir}/${name}" = type; }
+          ))
+        ];
+      in getFiles ./config-templates;
+
+      inherit (nixos-generate-config) hostPlatformSystem;
+      hostname = config.networking.hostName;
+    };
   };
 
   inherit (pkgs) nixos-option;
