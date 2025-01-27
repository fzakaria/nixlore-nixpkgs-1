From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/crashdump: Add option to pass architecture parameters to crashdump
Date: Mon, 27 Jan 2025 18:22:33 +0000
Message-ID: <377370.patch.d2ca3f3fee19@nixpkgs.nixlore.dev>
In-Reply-To: <377370@nixpkgs.nixlore.dev>
References: <377370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377370/commits/d2ca3f3fee19ba37422c7c536d7753575d6ecf30
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/crashdump.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/misc/crashdump.nix b/nixos/modules/misc/crashdump.nix
index 2582fde5246c..cb4a600a71e5 100644
--- a/nixos/modules/misc/crashdump.nix
+++ b/nixos/modules/misc/crashdump.nix
@@ -6,8 +6,8 @@
 }:
 let
   crashdump = config.boot.crashDump;
-
   kernelParams = lib.concatStringsSep " " crashdump.kernelParams;
+  architectureOptions = lib.concatStringsSep " " crashdump.architectureOptions;
 
 in
 ###### interface
@@ -45,6 +45,16 @@ in
             Parameters that will be passed to the kernel kexec-ed on crash.
           '';
         };
+        architectureOptions = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
+          default = [
+            "--reset-vga"
+            "--console-vga"
+          ];
+          description = ''
+            Architecture options that will be passed to kexec.
+          '';
+        };
       };
     };
   };
@@ -55,9 +65,10 @@ in
     boot = {
       postBootCommands = ''
         echo "loading crashdump kernel...";
-        ${pkgs.kexec-tools}/sbin/kexec -p /run/current-system/kernel \
+        ${pkgs.kexec-tools}/sbin/kexec \
+        --load-panic /run/current-system/kernel \
         --initrd=/run/current-system/initrd \
-        --reset-vga --console-vga \
+        ${architectureOptions} \
         --command-line="init=$(readlink -f /run/current-system/init) irqpoll maxcpus=1 reset_devices ${kernelParams}"
       '';
       kernelParams = [
