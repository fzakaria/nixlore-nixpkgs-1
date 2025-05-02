From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/grub: add support for loading device-tree
Date: Fri, 02 May 2025 21:23:23 +0000
Message-ID: <403746.patch.e3a44d2e9fa3@nixpkgs.nixlore.dev>
In-Reply-To: <403746@nixpkgs.nixlore.dev>
References: <403746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403746/commits/e3a44d2e9fa3d4e6275487760fdd6e22932b4ed0
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/system/boot/loader/grub/grub.nix  | 19 +++++++++++++++++++
 .../system/boot/loader/grub/install-grub.pl   |  8 ++++++++
 2 files changed, 27 insertions(+)

diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index 4b319f969d66..7736c763589d 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -769,6 +769,16 @@ in
         '';
       };
 
+      loadDeviceTree = mkOption {
+        default = with config.hardware.deviceTree; enable && name != null;
+        type = types.bool;
+        defaultText = ''with config.hardware.deviceTree; enable && name != null'';
+        description = ''
+          Load the devicetree blob specified by `config.hardware.deviceTree.name`
+          and instruct grub to pass this DTB to linux.
+        '';
+      };
+
     };
 
   };
@@ -798,6 +808,10 @@ in
 
       boot.loader.supportsInitrdSecrets = true;
 
+      boot.bootspec.extensions."org.nixos.grub" = lib.mkIf cfg.loadDeviceTree {
+        devicetree = "${config.hardware.deviceTree.package}/${config.hardware.deviceTree.name}";
+      };
+
       system.systemBuilderArgs.configurationName = cfg.configurationName;
       system.systemBuilderCommands = ''
         echo -n "$configurationName" > $out/configuration-name
@@ -892,6 +906,11 @@ in
             assertion = if args.efiSysMountPoint == null then true else hasPrefix "/" args.efiSysMountPoint;
             message = "EFI paths must be absolute, not ${args.efiSysMountPoint}";
           }
+          {
+            assertion =
+              cfg.loadDeviceTree -> config.hardware.deviceTree.enable -> config.hardware.deviceTree.name != null;
+            message = "Cannot load devicetree without 'config.hardware.deviceTree.enable' enabled and 'config.hardware.deviceTree.name' set";
+          }
         ]
         ++ forEach args.devices (device: {
           assertion = device == "nodev" || hasPrefix "/" device;
diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
index 12a3bcded24c..f2c788bc9341 100644
--- a/nixos/modules/system/boot/loader/grub/install-grub.pl
+++ b/nixos/modules/system/boot/loader/grub/install-grub.pl
@@ -467,6 +467,13 @@ sub addEntry {
 
     my $kernel = copyToKernelsDir(Cwd::abs_path("$path/kernel"));
     my $initrd = copyToKernelsDir(Cwd::abs_path("$path/initrd"));
+    my $json_text = read_file("$path/boot.json");
+    my $data = decode_json($json_text);
+    my $devicetree;
+    if (exists $data->{"org.nixos.grub"} && exists $data->{"org.nixos.grub"}->{devicetree}) {
+        $devicetree = $data->{"org.nixos.grub"}->{devicetree};
+    }
+    my $fdtfile = defined $devicetree ? copyToKernelsDir(Cwd::abs_path("$devicetree")) : undef;
 
     # Include second initrd with secrets
     if (-e -x "$path/append-initrd-secrets") {
@@ -518,6 +525,7 @@ sub addEntry {
     }
     $conf .= "  $extraPerEntryConfig\n" if $extraPerEntryConfig;
     $conf .= "  multiboot $xen $xenParams\n" if $xen;
+    $conf .= "  devicetree $fdtfile\n" if $fdtfile;
     $conf .= "  " . ($xen ? "module" : "linux") . " $kernel $kernelParams\n";
     $conf .= "  " . ($xen ? "module" : "initrd") . " $initrd\n";
     $conf .= "}\n\n";
