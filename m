From: "Anders Johan Jamtli" <anders@jamtli.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] nixos/qemu-vm: add option to specify security model to use for a shared directory
Date: Sat, 10 Feb 2024 17:03:47 +0000
Message-ID: <287821.patch.777f5b67c2dd@nixpkgs.nixlore.dev>
In-Reply-To: <287821@nixpkgs.nixlore.dev>
References: <287821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287821/commits/777f5b67c2dd48b445de457243ee480c4bec7fb3
X-GitHub-Login: ajamtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 57e2c38301a0..919c0220def6 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -250,7 +250,7 @@ let
           ${concatStringsSep " " config.virtualisation.qemu.networkingOptions} \
           ${concatStringsSep " \\\n    "
             (mapAttrsToList
-              (tag: share: "-virtfs local,path=${share.source},security_model=none,mount_tag=${tag}")
+              (tag: share: "-virtfs local,path=${share.source},security_model=${share.securityModel},mount_tag=${tag}")
               config.virtualisation.sharedDirectories)} \
           ${drivesCmdLine config.virtualisation.qemu.drives} \
           ${concatStringsSep " \\\n    " config.virtualisation.qemu.options} \
@@ -474,6 +474,11 @@ in
               type = types.path;
               description = lib.mdDoc "The mount point of the directory inside the virtual machine";
             };
+            options.securityModel = mkOption {
+              type = types.enum [ "passthrough" "mapped" "mapped-xattr" "mapped-file" "none" ];
+              default = "none";
+              description = lib.mdDoc "The security model to use for this share";
+            };
           });
         default = { };
         example = {
