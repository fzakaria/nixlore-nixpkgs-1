From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use vim instead of nano
Date: Fri, 15 Mar 2024 07:00:50 +0000
Message-ID: <296088.patch.f081edb7369c@nixpkgs.nixlore.dev>
In-Reply-To: <296088@nixpkgs.nixlore.dev>
References: <296088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296088/commits/f081edb7369c466868da9c35f039b94aa3a30181
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/installing.chapter.md |  4 ++--
 nixos/modules/programs/environment.nix              |  2 +-
 nixos/modules/programs/nano.nix                     |  2 +-
 nixos/modules/programs/neovim.nix                   | 10 +++++-----
 4 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index c7deb07352f1..f3c678ccce0a 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -410,7 +410,7 @@ Use the following commands:
     needs:
 
     ```ShellSession
-    # nano /mnt/etc/nixos/configuration.nix
+    # vim /mnt/etc/nixos/configuration.nix
     ```
 
     If you're using the graphical ISO image, other editors may be
@@ -574,7 +574,7 @@ With a partitioned disk.
 # mkdir -p /mnt/boot                      # (for UEFI systems only)
 # mount /dev/disk/by-label/boot /mnt/boot # (for UEFI systems only)
 # nixos-generate-config --root /mnt
-# nano /mnt/etc/nixos/configuration.nix
+# vim /mnt/etc/nixos/configuration.nix
 # nixos-install
 # reboot
 ```
diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
index 8ac723f42f61..d8c55a735490 100644
--- a/nixos/modules/programs/environment.nix
+++ b/nixos/modules/programs/environment.nix
@@ -21,7 +21,7 @@ in
         # note: many programs exec() this directly, so default options for less must not
         # be specified here; do so in the default value of programs.less.envVariables instead
         PAGER = mkDefault "less";
-        EDITOR = mkDefault "nano";
+        EDITOR = mkDefault "vim";
       };
 
     # since we set PAGER to this above, make sure it's installed
diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
index 461681b59863..94193892ecb8 100644
--- a/nixos/modules/programs/nano.nix
+++ b/nixos/modules/programs/nano.nix
@@ -8,7 +8,7 @@ in
   options = {
     programs.nano = {
       enable = lib.mkEnableOption (lib.mdDoc "nano") // {
-        default = true;
+        default = false;
       };
 
       package = lib.mkPackageOption pkgs "nano" { };
diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
index 77abec7ef7e9..ee6b1b3f5677 100644
--- a/nixos/modules/programs/neovim.nix
+++ b/nixos/modules/programs/neovim.nix
@@ -9,8 +9,8 @@ in
   options.programs.neovim = {
     enable = mkOption {
       type = types.bool;
-      default = false;
-      example = true;
+      default = true;
+      example = false;
       description = lib.mdDoc ''
         Whether to enable Neovim.
 
@@ -23,7 +23,7 @@ in
 
     defaultEditor = mkOption {
       type = types.bool;
-      default = false;
+      default = true;
       description = lib.mdDoc ''
         When enabled, installs neovim and configures neovim to be the default editor
         using the EDITOR environment variable.
@@ -32,7 +32,7 @@ in
 
     viAlias = mkOption {
       type = types.bool;
-      default = false;
+      default = true;
       description = lib.mdDoc ''
         Symlink {command}`vi` to {command}`nvim` binary.
       '';
@@ -40,7 +40,7 @@ in
 
     vimAlias = mkOption {
       type = types.bool;
-      default = false;
+      default = true;
       description = lib.mdDoc ''
         Symlink {command}`vim` to {command}`nvim` binary.
       '';
