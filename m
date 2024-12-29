From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/47] nixos/boot.initrd.supportedFilesystems.vboxsf: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:56 +0000
Message-ID: <369234.patch.3963bd43294b@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/3963bd43294bd6ebf02ae0ae5560d92cbe8db593
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/vboxsf.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/vboxsf.nix b/nixos/modules/tasks/filesystems/vboxsf.nix
index 3271351a5bca..8a139a7727d9 100644
--- a/nixos/modules/tasks/filesystems/vboxsf.nix
+++ b/nixos/modules/tasks/filesystems/vboxsf.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   inInitrd = config.boot.initrd.supportedFilesystems.vboxsf or false;
@@ -18,11 +15,11 @@ let
 in
 
 {
-  config = mkIf (config.boot.supportedFilesystems.vboxsf or false) {
+  config = lib.mkIf (config.boot.supportedFilesystems.vboxsf or false) {
 
     system.fsPackages = [ package ];
 
-    boot.initrd.kernelModules = mkIf inInitrd [ "vboxsf" ];
+    boot.initrd.kernelModules = lib.mkIf inInitrd [ "vboxsf" ];
 
   };
 }
