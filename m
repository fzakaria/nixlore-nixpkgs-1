From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/47] nixos/boot.supportedFilesystems: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:55 +0000
Message-ID: <369234.patch.e13c1e8885c1@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/e13c1e8885c13a63f18c53fb8c408024e0115473
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/exfat.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/exfat.nix b/nixos/modules/tasks/filesystems/exfat.nix
index 9b013c8e9b85..d14b337f5269 100644
--- a/nixos/modules/tasks/filesystems/exfat.nix
+++ b/nixos/modules/tasks/filesystems/exfat.nix
@@ -4,11 +4,8 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 {
-  config = mkIf (config.boot.supportedFilesystems.exfat or false) {
+  config = lib.mkIf (config.boot.supportedFilesystems.exfat or false) {
     system.fsPackages =
       if config.boot.kernelPackages.kernelOlder "5.7" then
         [
