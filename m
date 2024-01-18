From: "Kosyrev Serge" <kosyrev.serge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luksroot: add a boot.initrd.luks.devices.DEV.cryptsetupOpenExtraArgs option passthrough
Date: Thu, 18 Jan 2024 21:40:39 +0000
Message-ID: <281880.patch.57d0c8bb5270@nixpkgs.nixlore.dev>
In-Reply-To: <281880@nixpkgs.nixlore.dev>
References: <281880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281880/commits/57d0c8bb5270d1d644018023daa1b56164236810
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 221e90b6f38f..901b5c8e0dd2 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -148,7 +148,8 @@ let
     csopen = "cryptsetup luksOpen ${dev.device} ${dev.name}"
            + optionalString dev.allowDiscards " --allow-discards"
            + optionalString dev.bypassWorkqueues " --perf-no_read_workqueue --perf-no_write_workqueue"
-           + optionalString (dev.header != null) " --header=${dev.header}";
+           + optionalString (dev.header != null) " --header=${dev.header}"
+           + optionalString (dev.cryptsetupOpenExtraArgs != []) " ${builtins.concatStringsSep " " dev.cryptsetupOpenExtraArgs}";
     cschange = "cryptsetup luksChangeKey ${dev.device} ${optionalString (dev.header != null) "--header=${dev.header}"}";
     fido2luksCredentials = dev.fido2.credentials ++ optional (dev.fido2.credential != null) dev.fido2.credential;
   in ''
@@ -708,6 +709,14 @@ in
             '';
           };
 
+          cryptsetupOpenExtraArgs = mkOption {
+            default = [];
+            type = types.listOf types.str;
+            description = lib.mdDoc ''
+              Generic passthrough for the cryptsetup luksOpen command options.
+            '';
+          };
+
           fallbackToPassword = mkOption {
             default = false;
             type = types.bool;
