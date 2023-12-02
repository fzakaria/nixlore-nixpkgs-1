From: "Dustin Frisch" <fooker@lab.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] generic-extlinux-compatible: Add option to set extlinux.conf prompt value
Date: Sat, 02 Dec 2023 13:26:52 +0000
Message-ID: <271663.patch.d11a690f6eaf@nixpkgs.nixlore.dev>
In-Reply-To: <271663@nixpkgs.nixlore.dev>
References: <271663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271663/commits/d11a690f6eafb3f6874d2787c8b95c9b136ffb28
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Always add the `PROMPT` option to the generated extlinux.conf with
default value set to `true` but allowing to disable the prompt
completely.

Requires u-boot/739e8361f3fe78038251216df6096a32bc2d5839 to work.
---
 .../generic-extlinux-compatible/default.nix       | 15 +++++++++++++++
 .../extlinux-conf-builder.sh                      |  7 +++++--
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
index 2b75707ad99e..dc3558860360 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
@@ -45,6 +45,20 @@ in
         '';
       };
 
+      showPrompt = mkOption {
+        default = true;
+        type = types.bool;
+        description = lib.mdDoc ''
+          Whether to prompt for user selection in boot menu.
+
+          When enabled, the bootloader will show a menu allowing to select
+          a generation to boot.
+
+          Disabling the prompt will not show the menu and always boot into
+          the default boot entry regardless of timeout or configuration limit.
+        '';
+      };
+
       configurationLimit = mkOption {
         default = 20;
         example = 10;
@@ -70,6 +84,7 @@ in
 
   config = let
     builderArgs = "-g ${toString cfg.configurationLimit} -t ${timeoutStr}"
+      + lib.optionalString cfg.showPrompt " -p"
       + lib.optionalString (dtCfg.name != null) " -n ${dtCfg.name}"
       + lib.optionalString (!cfg.useGenerationDeviceTree) " -r";
   in
diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
index f2b281d23292..d152c1204450 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
@@ -6,16 +6,17 @@ export PATH=/empty
 for i in @path@; do PATH=$PATH:$i/bin; done
 
 usage() {
-    echo "usage: $0 -t <timeout> -c <path-to-default-configuration> [-d <boot-dir>] [-g <num-generations>] [-n <dtbName>] [-r]" >&2
+    echo "usage: $0 -t <timeout> [-p] -c <path-to-default-configuration> [-d <boot-dir>] [-g <num-generations>] [-n <dtbName>] [-r]" >&2
     exit 1
 }
 
 timeout=                # Timeout in centiseconds
+prompt=0                # Enable prompt
 default=                # Default configuration
 target=/boot            # Target directory
 numGenerations=0        # Number of other generations to include in the menu
 
-while getopts "t:c:d:g:n:r" opt; do
+while getopts "t:pc:d:g:n:r" opt; do
     case "$opt" in
         t) # U-Boot interprets '0' as infinite and negative as instant boot
             if [ "$OPTARG" -lt 0 ]; then
@@ -26,6 +27,7 @@ while getopts "t:c:d:g:n:r" opt; do
                 timeout=$((OPTARG * 10))
             fi
             ;;
+        p) prompt=1 ;;
         c) default="$OPTARG" ;;
         d) target="$OPTARG" ;;
         g) numGenerations="$OPTARG" ;;
@@ -128,6 +130,7 @@ DEFAULT nixos-default
 
 MENU TITLE ------------------------------------------------------------
 TIMEOUT $timeout
+PROMPT $prompt
 EOF
 
 addEntry $default default >> $tmpFile
