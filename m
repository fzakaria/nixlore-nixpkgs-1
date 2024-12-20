From: "Alice Jacka" <jacka.alice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/init-script: add timestampFormat option
Date: Fri, 20 Dec 2024 23:37:16 +0000
Message-ID: <366958.patch.2e8646bf5d4b@nixpkgs.nixlore.dev>
In-Reply-To: <366958@nixpkgs.nixlore.dev>
References: <366958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366958/commits/2e8646bf5d4b9e04f3fbf543424b7506db094d7b
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/boot/loader/init-script/init-script-builder.sh     | 4 ++--
 nixos/modules/system/boot/loader/init-script/init-script.nix  | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/loader/init-script/init-script-builder.sh b/nixos/modules/system/boot/loader/init-script/init-script-builder.sh
index 6c21dfaac09d..8d039c02febf 100644
--- a/nixos/modules/system/boot/loader/init-script/init-script-builder.sh
+++ b/nixos/modules/system/boot/loader/init-script/init-script-builder.sh
@@ -65,7 +65,7 @@ addEntry "@distroName@ - Default" $defaultConfig ""
 # Add all generations of the system profile to the menu, in reverse
 # (most recent to least recent) order.
 for link in $((ls -d $defaultConfig/specialisation/* ) | sort -n); do
-    date=$(stat --printf="%y\n" $link | sed 's/\..*//')
+    date=$(stat --printf="%y\n" $link | sed 's/\..*//') # FIXME: This seems redundant, variable isn't used
     addEntry "@distroName@ - variation" $link ""
 done
 
@@ -74,7 +74,7 @@ for generation in $(
     | sed 's/system-\([0-9]\+\)-link/\1/' \
     | sort -n -r); do
     link=/nix/var/nix/profiles/system-$generation-link
-    date=$(stat --printf="%y\n" $link | sed 's/\..*//')
+    date=$(date "+@timestampFormat@" -d "@$(stat --printf="%Y\n" $link | sed 's/\..*//')")
     if [ -d $link/kernel ]; then
       kernelVersion=$(cd $(dirname $(readlink -f $link/kernel))/lib/modules && echo *)
       suffix="($date - $kernelVersion)"
diff --git a/nixos/modules/system/boot/loader/init-script/init-script.nix b/nixos/modules/system/boot/loader/init-script/init-script.nix
index 46abdec71db6..55409ba58a64 100644
--- a/nixos/modules/system/boot/loader/init-script/init-script.nix
+++ b/nixos/modules/system/boot/loader/init-script/init-script.nix
@@ -15,6 +15,7 @@ let
     replacements = {
       inherit (pkgs) bash;
       inherit (config.system.nixos) distroName;
+      inherit (config.boot.loader) timestampFormat;
       path = lib.makeBinPath [
         pkgs.coreutils
         pkgs.gnused
