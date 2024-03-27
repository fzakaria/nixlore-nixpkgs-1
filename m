From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/initrd-ssh: fix when using nixos-rebuild build-vm-with-bootloader
Date: Wed, 27 Mar 2024 12:15:48 +0000
Message-ID: <299474.patch.0abbbe4165d9@nixpkgs.nixlore.dev>
In-Reply-To: <299474@nixpkgs.nixlore.dev>
References: <299474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299474/commits/0abbbe4165d91ad5008c8ae9a810dcb6013cf8a2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/initrd-ssh.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
index 474f89e1ccf3..848bf13c17a0 100644
--- a/nixos/modules/system/boot/initrd-ssh.nix
+++ b/nixos/modules/system/boot/initrd-ssh.nix
@@ -57,6 +57,17 @@ in
     hostKeys = mkOption {
       type = types.listOf (types.either types.str types.path);
       default = [ ];
+      # Copy paths to the nix store to mimic what closureInfo would be doing when nixos-rebuild build-vm-with-bootloader is used.
+      # Otherwise the store entries no longer match when building the initrd there, as closreInfo copies paths with no derivations available *again* to the nix store.
+      apply = map (
+        path:
+        if isPath path then
+          (pkgs.runCommand (baseNameOf path) { } ''
+            cp ${path} $out
+          '')
+        else
+          path
+      );
       example = [
         "/etc/secrets/initrd/ssh_host_rsa_key"
         "/etc/secrets/initrd/ssh_host_ed25519_key"
