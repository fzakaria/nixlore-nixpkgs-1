From: "Dustin Frisch" <fooker@lab.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] generic-extlinux-compatible: Add option to set extlinux.conf prompt value
Date: Wed, 12 Jun 2024 22:15:19 +0000
Message-ID: <319400.patch.cdd32224a357@nixpkgs.nixlore.dev>
In-Reply-To: <319400@nixpkgs.nixlore.dev>
References: <319400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319400/commits/cdd32224a3570ec1400491f970f820d5fde2aee3
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the `PROMPT` option to the generated extlinux.conf with the given
value if specified in config.
---
 .../generic-extlinux-compatible/default.nix   | 19 +++++++++++++++++++
 .../extlinux-conf-builder.sh                  | 10 ++++++++--
 2 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
index 2b75707ad99e..e962da2bb64b 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
@@ -45,6 +45,24 @@ in
         '';
       };
 
+      prompt = mkOption {
+        default = null;
+        type = types.nullOr types.bool;
+        description = ''
+          Whether to show or hide the prompt for user selection in boot menu.
+
+          When set to `true`, the bootloader will show a menu allowing to select
+          a generation to boot.
+
+          When set to `false`, the bootloader will prevent the menu from being
+          show. Disabling the prompt will not show the menu and always boot into
+          the default boot entry regardless of timeout or configuration limit.
+
+          When set to `null`, the default. The prompt config will be omitted and
+          the bootloader default will be used.
+        '';
+      };
+
       configurationLimit = mkOption {
         default = 20;
         example = 10;
@@ -70,6 +88,7 @@ in
 
   config = let
     builderArgs = "-g ${toString cfg.configurationLimit} -t ${timeoutStr}"
+      + lib.optionalString (cfg.prompt != null) " -p ${if cfg.prompt then "1" else "0"}"
       + lib.optionalString (dtCfg.name != null) " -n ${dtCfg.name}"
       + lib.optionalString (!cfg.useGenerationDeviceTree) " -r";
   in
diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
index f2b281d23292..5be0b06330bc 100644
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
+prompt=                 # Prompt value
 default=                # Default configuration
 target=/boot            # Target directory
 numGenerations=0        # Number of other generations to include in the menu
 
-while getopts "t:c:d:g:n:r" opt; do
+while getopts "t:p:c:d:g:n:r" opt; do
     case "$opt" in
         t) # U-Boot interprets '0' as infinite and negative as instant boot
             if [ "$OPTARG" -lt 0 ]; then
@@ -26,6 +27,7 @@ while getopts "t:c:d:g:n:r" opt; do
                 timeout=$((OPTARG * 10))
             fi
             ;;
+        p) prompt=$OPTARG ;;
         c) default="$OPTARG" ;;
         d) target="$OPTARG" ;;
         g) numGenerations="$OPTARG" ;;
@@ -130,6 +132,10 @@ MENU TITLE ------------------------------------------------------------
 TIMEOUT $timeout
 EOF
 
+if [ ! -z "$prompt" ]; then
+  echo "PROMPT $prompt" >> $tmpFile
+fi
+
 addEntry $default default >> $tmpFile
 
 if [ "$numGenerations" -gt 0 ]; then
