From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs: fix shellcheck findings with enableStrictShellChecks enabled
Date: Fri, 18 Oct 2024 15:30:52 +0000
Message-ID: <349560.patch.0594e3ec56df@nixpkgs.nixlore.dev>
In-Reply-To: <349560@nixpkgs.nixlore.dev>
References: <349560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349560/commits/0594e3ec56df0fc71be5dd80f5256c802d61d71f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 03b67438d7b6..d50b43b3777b 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -57,6 +57,7 @@ let
   # latter case it makes one last attempt at importing, allowing the system to
   # (eventually) boot even with a degraded pool.
   importLib = {zpoolCmd, awkCmd, cfgZfs}: ''
+    # shellcheck disable=SC2013
     for o in $(cat /proc/cmdline); do
       case $o in
         zfs_force|zfs_force=1|zfs_force=y)
@@ -80,6 +81,7 @@ let
     }
     poolImport() {
       pool="$1"
+      # shellcheck disable=SC2086
       "${zpoolCmd}" import -d "${cfgZfs.devNodes}" -N $ZFS_FORCE "$pool"
     }
   '';
@@ -146,7 +148,7 @@ let
         if ! poolImported "${pool}"; then
           echo -n "importing ZFS pool \"${pool}\"..."
           # Loop across the import until it succeeds, because the devices needed may not be discovered yet.
-          for trial in `seq 1 60`; do
+          for _ in $(seq 1 60); do
             poolReady "${pool}" && poolImport "${pool}" && break
             sleep 1
           done
@@ -157,7 +159,7 @@ let
 
 
           ${lib.optionalString keyLocations.hasKeys ''
-            ${keyLocations.command} | while IFS=$'\t' read ds kl ks; do
+            ${keyLocations.command} | while IFS=$'\t' read -r ds kl ks; do
               {
               if [[ "$ks" != unavailable ]]; then
                 continue
@@ -613,7 +615,7 @@ in
             echo -n "importing root ZFS pool \"${pool}\"..."
             # Loop across the import until it succeeds, because the devices needed may not be discovered yet.
             if ! poolImported "${pool}"; then
-              for trial in `seq 1 60`; do
+              for _ in $(seq 1 60); do
                 poolReady "${pool}" > /dev/null && msg="$(poolImport "${pool}" 2>&1)" && break
                 sleep 1
                 echo -n .
@@ -865,6 +867,7 @@ in
           Type = "simple";
         };
         script = ''
+          # shellcheck disable=SC2046
           ${cfgZfs.package}/bin/zpool scrub -w ${
             if cfgScrub.pools != [] then
               (lib.concatStringsSep " " cfgScrub.pools)
