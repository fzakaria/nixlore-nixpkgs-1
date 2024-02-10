From: "Anders Johan Jamtli" <anders@jamtli.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] nixos/qemu-vm: added description of security model options, removed 'mapped' security model
Date: Sat, 10 Feb 2024 17:03:48 +0000
Message-ID: <287821.patch.200e3a934bec@nixpkgs.nixlore.dev>
In-Reply-To: <287821@nixpkgs.nixlore.dev>
References: <287821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287821/commits/200e3a934bec15ed3df2e1510789162cc3bdb904
X-GitHub-Login: ajamtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michele Guerini Rocco <rnhmjoj@users.noreply.github.com>
---
 nixos/modules/virtualisation/qemu-vm.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 919c0220def6..c5c691ed0ff8 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -475,9 +475,16 @@ in
               description = lib.mdDoc "The mount point of the directory inside the virtual machine";
             };
             options.securityModel = mkOption {
-              type = types.enum [ "passthrough" "mapped" "mapped-xattr" "mapped-file" "none" ];
+              type = types.enum [ "passthrough" "mapped-xattr" "mapped-file" "none" ];
               default = "none";
-              description = lib.mdDoc "The security model to use for this share";
+              description = lib.mdDoc ''
+                The security model to use for this share:
+
+                - `passthrough`: files are stored using the same credentials as they are created on the guest (this requires QEMU to run as root)
+                - `mapped-xattr`: some of the file attributes like uid, gid, mode bits and link target are stored as file attributes
+                - `mapped-file`: the attributes are stored in the hidden .virtfs_metadata directory. Directories exported by this security model cannot interact with other unix tools
+                - `none`: same as "passthrough" except the sever won't report failures if it fails to set file attributes like ownership
+              '';
             };
           });
         default = { };
