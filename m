From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/grub: add devicetree support
Date: Mon, 14 Oct 2024 12:53:05 +0000
Message-ID: <348528.patch.25ca54b043b7@nixpkgs.nixlore.dev>
In-Reply-To: <348528@nixpkgs.nixlore.dev>
References: <348528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348528/commits/25ca54b043b767806a3c40ade33c68f32fe73e75
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/system/boot/loader/grub/grub.nix  | 21 +++++++++++++++++++
 .../system/boot/loader/grub/install-grub.pl   |  2 ++
 2 files changed, 23 insertions(+)

diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index 72e8e4c0d081..d9065468aaf6 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -694,6 +694,18 @@ in
         '';
       };
 
+      installDeviceTree = mkOption {
+        default = with config.hardware.deviceTree; enable && name != null;
+        type = types.bool;
+        defaultText = ''with config.hardware.deviceTree; enable && name != null'';
+        description = ''
+          Symlink the devicetree blob specified by config.hardware.deviceTree.name to
+          /nix/var/nix/profiles/system-{index}-link/fdtfile and instruct grub to pass this DTB to linux.
+          Grub Will copy the real fdtfile (i.e. `readlink fdtfile`) to the ESP if boot.loader.grub.copyKernels
+          is set to true.
+        '';
+      };
+
     };
 
   };
@@ -723,6 +735,8 @@ in
       system.systemBuilderArgs.configurationName = cfg.configurationName;
       system.systemBuilderCommands = ''
         echo -n "$configurationName" > $out/configuration-name
+      '' + optionalString cfg.installDeviceTree ''
+          ln -s "${config.hardware.deviceTree.package}/${config.hardware.deviceTree.name}" $out/fdtfile
       '';
 
       system.build.installBootLoader =
@@ -783,6 +797,13 @@ in
           assertion = !(options.boot.loader.grub.version.isDefined && cfg.version == 1);
           message = "Support for version 0.9x of GRUB was removed after being unsupported upstream for around a decade";
         }
+        {
+          assertion =
+            cfg.installDeviceTree
+            -> config.hardware.deviceTree.enable
+            -> config.hardware.deviceTree.name != null;
+          message = "Cannot install devicetree without 'config.hardware.deviceTree.enable' enabled and 'config.hardware.deviceTree.name' set";
+        }
       ] ++ flip concatMap cfg.mirroredBoots (args: [
         {
           assertion = args.devices != [ ];
diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
index 12a3bcded24c..13c8e0149882 100644
--- a/nixos/modules/system/boot/loader/grub/install-grub.pl
+++ b/nixos/modules/system/boot/loader/grub/install-grub.pl
@@ -467,6 +467,7 @@ sub addEntry {
 
     my $kernel = copyToKernelsDir(Cwd::abs_path("$path/kernel"));
     my $initrd = copyToKernelsDir(Cwd::abs_path("$path/initrd"));
+    my $fdtfile = -e "$path/fdtfile" ? copyToKernelsDir(Cwd::abs_path("$path/fdtfile")) : undef;
 
     # Include second initrd with secrets
     if (-e -x "$path/append-initrd-secrets") {
@@ -518,6 +519,7 @@ sub addEntry {
     }
     $conf .= "  $extraPerEntryConfig\n" if $extraPerEntryConfig;
     $conf .= "  multiboot $xen $xenParams\n" if $xen;
+    $conf .= "  devicetree $fdtfile\n" if $fdtfile;
     $conf .= "  " . ($xen ? "module" : "linux") . " $kernel $kernelParams\n";
     $conf .= "  " . ($xen ? "module" : "initrd") . " $initrd\n";
     $conf .= "}\n\n";
