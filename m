From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/appliance-repart-image: enhance reproducibility of VFAT ESP
Date: Thu, 08 Feb 2024 12:32:53 +0000
Message-ID: <287237.patch.e665b42cf6ef@nixpkgs.nixlore.dev>
In-Reply-To: <287237@nixpkgs.nixlore.dev>
References: <287237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287237/commits/e665b42cf6ef9cfb8d3f56706697560737d905fb
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...uilding-images-via-systemd-repart.chapter.md | 17 +++++++++++------
 nixos/tests/appliance-repart-image.nix          | 16 +++++++++++-----
 2 files changed, 22 insertions(+), 11 deletions(-)

diff --git a/nixos/doc/manual/installation/building-images-via-systemd-repart.chapter.md b/nixos/doc/manual/installation/building-images-via-systemd-repart.chapter.md
index 10bee156d113..e9091a4f376a 100644
--- a/nixos/doc/manual/installation/building-images-via-systemd-repart.chapter.md
+++ b/nixos/doc/manual/installation/building-images-via-systemd-repart.chapter.md
@@ -98,12 +98,17 @@ in
       name = "image";
       partitions = {
         "esp" = {
-          contents = {
-            "/EFI/BOOT/BOOT${lib.toUpper efiArch}.EFI".source =
-              "${pkgs.systemd}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";
-
-            "/EFI/Linux/${config.system.boot.loader.ukiFile}".source =
-              "${config.system.build.uki}/${config.system.boot.loader.ukiFile}";
+          contents = let
+            espContents = pkgs.runCommand "esp-contents" { } ''
+              mkdir -p $out/EFI/BOOT
+              mkdir -p $out/EFI/Linux
+
+              cp ${pkgs.systemd}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi $out/EFI/BOOT/BOOT${lib.toUpper efiArch}.EFI
+              cp ${config.system.build.uki}/${config.system.boot.loader.ukiFile} $out/EFI/Linux/${config.system.boot.loader.ukiFile}
+            '';
+          in
+          {
+            "/".source = espContents;
           };
           repartConfig = {
             Type = "esp";
diff --git a/nixos/tests/appliance-repart-image.nix b/nixos/tests/appliance-repart-image.nix
index 861369b9f3ca..9b0affdbc661 100644
--- a/nixos/tests/appliance-repart-image.nix
+++ b/nixos/tests/appliance-repart-image.nix
@@ -47,13 +47,19 @@ in
           contents =
             let
               efiArch = config.nixpkgs.hostPlatform.efiArch;
+              # We build the ESP contents in a separate derivation to have fixed creation timestamps,
+              # as they are mcopied by systemd-repart, which creates the parent directories with undeterministic
+              # timestamps if they don't exist.
+              espContents = pkgs.runCommand "esp-contents" { } ''
+                mkdir -p $out/EFI/BOOT
+                mkdir -p $out/EFI/Linux
+
+                cp ${pkgs.systemd}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi $out/EFI/BOOT/BOOT${lib.toUpper efiArch}.EFI
+                cp ${config.system.build.uki}/${config.system.boot.loader.ukiFile} $out/EFI/Linux/${config.system.boot.loader.ukiFile}
+              '';
             in
             {
-              "/EFI/BOOT/BOOT${lib.toUpper efiArch}.EFI".source =
-                "${pkgs.systemd}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";
-
-              "/EFI/Linux/${config.system.boot.loader.ukiFile}".source =
-                "${config.system.build.uki}/${config.system.boot.loader.ukiFile}";
+              "/".source = espContents;
             };
           repartConfig = {
             Type = "esp";
