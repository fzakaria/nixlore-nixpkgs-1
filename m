From: "Nazakat Umrani" <111883142+NazakatUmrani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added extraEntriesAtEnd option to grub
Date: Fri, 06 Dec 2024 20:04:04 +0000
Message-ID: <362554.patch.b9b9902504a1@nixpkgs.nixlore.dev>
In-Reply-To: <362554@nixpkgs.nixlore.dev>
References: <362554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362554/commits/b9b9902504a1cd8a183a1acdab02bd3fa95ddd01
X-GitHub-Login: NazakatUmrani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option allows the user to specify a list of extra entries to be added to the end of the grub menu.
---
 .../modules/system/boot/loader/grub/grub.nix  | 22 ++++++++++++++++++-
 .../system/boot/loader/grub/install-grub.pl   |  9 ++++++++
 2 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index 9c36651d6874..84db42db17ee 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -84,7 +84,7 @@ let
       inherit (cfg)
         extraConfig extraPerEntryConfig extraEntries forceInstall useOSProber
         extraGrubInstallArgs
-        extraEntriesBeforeNixOS extraPrepareConfig configurationLimit copyKernels
+        extraEntriesBeforeNixOS extraEntriesAtEnd extraPrepareConfig configurationLimit copyKernels
         default fsIdentifier efiSupport efiInstallAsRemovable gfxmodeEfi gfxmodeBios gfxpayloadEfi gfxpayloadBios
         users
         timeoutStyle
@@ -404,6 +404,26 @@ in
         '';
       };
 
+      extraEntriesAtEnd = mkOption {
+        default = "";
+        type = types.lines;
+        example = ''
+          # GRUB 2 example
+          menuentry "Windows 7" {
+            chainloader (hd0,4)+1
+          }
+
+          # GRUB 2 with UEFI example, chainloading another distro
+          menuentry "Fedora" {
+            set root=(hd1,1)
+            chainloader /efi/fedora/grubx64.efi
+          }
+        '';
+        description = ''
+          Any additional entries you want added to the GRUB boot menu at the end after NixOS and NixOS All Generations.
+        '';
+      };
+
       extraFiles = mkOption {
         type = types.attrsOf types.path;
         default = {};
diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
index 6f0f62546a01..9351e2330743 100644
--- a/nixos/modules/system/boot/loader/grub/install-grub.pl
+++ b/nixos/modules/system/boot/loader/grub/install-grub.pl
@@ -67,6 +67,7 @@ my $extraPrepareConfig = get("extraPrepareConfig");
 my $extraPerEntryConfig = get("extraPerEntryConfig");
 my $extraEntries = get("extraEntries");
 my $extraEntriesBeforeNixOS = get("extraEntriesBeforeNixOS") eq "true";
+my $extraEntriesAtEnd = get("extraEntriesAtEnd");
 my $splashImage = get("splashImage");
 my $splashMode = get("splashMode");
 my $entryOptions = get("entryOptions");
@@ -662,6 +663,14 @@ if (get("useOSProber") eq "true") {
     system(get("shell"), "-c", "pkgdatadir=$targetpackage/share/grub $targetpackage/etc/grub.d/30_os-prober >> $tmpFile");
 }
 
+## Append the extraEntriesAtEnd
+# rewrite the $conf variable from $tmpFile
+$conf = read_file($tmpFile);
+$conf .= "\n$extraEntriesAtEnd\n";
+
+#rewrite the tmp file
+writeFile($tmpFile, $conf);
+
 # Atomically switch to the new config
 rename $tmpFile, $confFile or die "cannot rename $tmpFile to $confFile: $!\n";
 
