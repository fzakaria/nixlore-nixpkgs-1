From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-stage-1: Fix FIDO2 udev rules
Date: Mon, 06 Jan 2025 10:21:24 +0000
Message-ID: <371384.patch.fd8696a17835@nixpkgs.nixlore.dev>
In-Reply-To: <371384@nixpkgs.nixlore.dev>
References: <371384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371384/commits/fd8696a17835a0150029765c25b9dd35e89868a5
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #368856
---
 nixos/modules/module-list.nix                |  1 +
 nixos/modules/system/boot/systemd/fido2.nix  | 32 ++++++++++++++++++++
 nixos/modules/system/boot/systemd/initrd.nix |  5 ---
 pkgs/os-specific/linux/systemd/default.nix   |  2 +-
 4 files changed, 34 insertions(+), 6 deletions(-)
 create mode 100644 nixos/modules/system/boot/systemd/fido2.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 16d4908d6b25..3e6174cfc79c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1690,6 +1690,7 @@
   ./system/boot/systemd.nix
   ./system/boot/systemd/coredump.nix
   ./system/boot/systemd/dm-verity.nix
+  ./system/boot/systemd/fido2.nix
   ./system/boot/systemd/initrd-secrets.nix
   ./system/boot/systemd/initrd.nix
   ./system/boot/systemd/journald.nix
diff --git a/nixos/modules/system/boot/systemd/fido2.nix b/nixos/modules/system/boot/systemd/fido2.nix
new file mode 100644
index 000000000000..c43089f4d7c3
--- /dev/null
+++ b/nixos/modules/system/boot/systemd/fido2.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.boot.initrd.systemd;
+in
+{
+  options = {
+    boot.initrd.systemd.fido2.enable = lib.mkEnableOption "systemd FIDO2 support" // {
+      default = cfg.package.withFido2;
+      defaultText = lib.literalExpression "config.boot.initrd.systemd.package.withFido2";
+    };
+  };
+
+  config = lib.mkIf cfg.fido2.enable {
+    boot.initrd.services.udev.packages = [
+      # TODO: Add a better way to include upstream rules files.
+      (pkgs.runCommand "udev-fido2" { } ''
+        mkdir -p $out/lib/udev/rules.d/
+        cp ${cfg.package}/lib/udev/rules.d/60-fido-id.rules $out/lib/udev/rules.d/60-fido-id.rules
+      '')
+    ];
+    boot.initrd.systemd.storePaths = [
+      "${pkgs.systemd}/lib/udev/fido_id"
+      "${cfg.package}/lib/cryptsetup/libcryptsetup-token-systemd-fido2.so"
+      "${pkgs.libfido2}/lib/libfido2.so.1"
+    ];
+  };
+}
diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 4a38e7ed1db6..3b07f2222ffa 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -547,11 +547,6 @@ in
           # Resolving sysroot symlinks without code exec
           "${pkgs.chroot-realpath}/bin/chroot-realpath"
         ]
-        ++ optionals cfg.package.withCryptsetup [
-          # fido2 support
-          "${cfg.package}/lib/cryptsetup/libcryptsetup-token-systemd-fido2.so"
-          "${pkgs.libfido2}/lib/libfido2.so.1"
-        ]
         ++ jobScripts
         ++ map (c: builtins.removeAttrs c [ "text" ]) (builtins.attrValues cfg.contents);
 
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 425775e9dd16..184616844021 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -778,7 +778,7 @@ stdenv.mkDerivation (finalAttrs: {
     # needed - and therefore `interfaceVersion` should be incremented.
     interfaceVersion = 2;
 
-    inherit withBootloader withCryptsetup withEfi withHostnamed withImportd withKmod
+    inherit withBootloader withCryptsetup withEfi withFido2 withHostnamed withImportd withKmod
       withLocaled withMachined withPortabled withTimedated withTpm2Tss withUtmp
       util-linux kmod kbd;
 
