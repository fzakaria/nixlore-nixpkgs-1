From: "Vladimir Panteleev" <git@cy.md>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/luksroot: Implement keyFileTimeout
Date: Tue, 31 Dec 2024 11:23:26 +0000
Message-ID: <369628.patch.2d1e20ec05f4@nixpkgs.nixlore.dev>
In-Reply-To: <369628@nixpkgs.nixlore.dev>
References: <369628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369628/commits/2d1e20ec05f40828957ed46d095fcc95fa0e9421
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The user can then specify a very large timeout if they want to
e.g. use remote unlocking to provision the key to the machine.
---
 nixos/modules/system/boot/luksroot.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index af7362231ea5..c72aa1412000 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -260,7 +260,8 @@ let
           ${
             if (dev.keyFile != null) then
               ''
-                if wait_target "key file" ${dev.keyFile}; then
+                local timeout=${optionalString (dev.keyFileTimeout != null) (toString dev.keyFileTimeout)}
+                if wait_target "key file" ${dev.keyFile} "$timeout"; then
                     ${csopen} --key-file=${dev.keyFile} \
                       ${optionalString (dev.keyFileSize != null) "--keyfile-size=${toString dev.keyFileSize}"} \
                       ${optionalString (dev.keyFileOffset != null) "--keyfile-offset=${toString dev.keyFileOffset}"}
@@ -1077,12 +1078,6 @@ in
         message = "boot.initrd.luks.devices.<name>.bypassWorkqueues is not supported for kernels older than 5.9";
       }
 
-      {
-        assertion =
-          !config.boot.initrd.systemd.enable -> all (x: x.keyFileTimeout == null) (attrValues luks.devices);
-        message = "boot.initrd.luks.devices.<name>.keyFileTimeout is only supported for systemd initrd";
-      }
-
       {
         assertion =
           config.boot.initrd.systemd.enable -> all (dev: !dev.fallbackToPassword) (attrValues luks.devices);
